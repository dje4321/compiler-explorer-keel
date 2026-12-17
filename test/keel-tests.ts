// Copyright (c) 2026, Compiler Explorer Authors
// All rights reserved.
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
//     * Redistributions of source code must retain the above copyright notice,
//       this list of conditions and the following disclaimer.
//     * Redistributions in binary form must reproduce the above copyright
//       notice, this list of conditions and the following disclaimer in the
//       documentation and/or other materials provided with the distribution.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.

import fs from 'node:fs';
import path from 'node:path';

import {describe, expect, it} from 'vitest';

import {KeelCompiler, keelDataSources} from '../lib/compilers/keel.js';
import {AsmParser} from '../lib/parsers/asm-parser.js';
import type {CompilerInfo} from '../types/compiler.interfaces.js';
import {makeCompilationEnvironment, makeFakeCompilerInfo, makeFakeParseFiltersAndOutputOptions} from './utils.js';

const languages = {keel: {id: 'keel'}};

function makeCompiler(props: Record<string, string> = {}) {
    const env = makeCompilationEnvironment({languages, props});
    return new KeelCompiler(
        makeFakeCompilerInfo({
            id: 'keel',
            exe: '/usr/local/bin/keel',
            lang: 'keel',
            ldPath: [],
            libPath: [],
            libsArr: [],
        }) as CompilerInfo,
        env,
    );
}

const asm = makeFakeParseFiltersAndOutputOptions({});
const object = makeFakeParseFiltersAndOutputOptions({binaryObject: true});
const executable = makeFakeParseFiltersAndOutputOptions({binary: true});

describe('KeelCompiler', () => {
    it('prints the assembly for the default target', () => {
        expect(makeCompiler().optionsForFilter(asm, 'output.s', [])).toEqual([
            'asm',
            '--target',
            'x86_64-linux-none',
            '-g',
            '-o',
            'output.s',
        ]);
    });

    it('builds an object file, which needs no entry point, for the binary object view', () => {
        expect(makeCompiler().optionsForFilter(object, 'output.s', [])).toEqual([
            'build',
            '--target',
            'x86_64-linux-none',
            '-g',
            '-o',
            'output.s',
            '--compile-only',
        ]);
    });

    it('links an executable for the binary view and for execution', () => {
        expect(makeCompiler().optionsForFilter(executable, 'output.s', [])).toEqual([
            'build',
            '--target',
            'x86_64-linux-none',
            '-g',
            '-o',
            'output.s',
        ]);
    });

    it("uses the compiler entry's target", () => {
        const compiler = makeCompiler({'compiler.keel.target': 'x86_64-uefi-none'});
        expect(compiler.optionsForFilter(asm, 'output.s', [])).toContain('x86_64-uefi-none');
    });

    it('leaves the target to the user when the options name one', () => {
        for (const userOptions of [
            ['-t', 'x86_64-uefi-none'],
            ['-tx86_64-uefi-none'],
            ['--target', 'x86_64-uefi-none'],
            ['--target=x86_64-uefi-none'],
        ]) {
            expect(makeCompiler().optionsForFilter(asm, 'output.s', userOptions)).not.toContain('--target');
        }
        expect(KeelCompiler.namesTarget(['--soft-float'])).toBe(false);
    });

    it('passes the binutils directory to builds only', () => {
        const compiler = makeCompiler({'compiler.keel.binutils': '/opt/binutils/bin'});
        expect(compiler.optionsForFilter(asm, 'output.s', [])).not.toContain('--binutils');
        for (const filters of [object, executable]) {
            const options = compiler.optionsForFilter(filters, 'output.s', []);
            expect(options.slice(options.indexOf('--binutils'))).toEqual(['--binutils', '/opt/binutils/bin']);
        }
    });

    it('puts the command first, then the user options and the file', () => {
        const args = makeCompiler().prepareArguments(
            ['--soft-float'],
            asm,
            {},
            '/tmp/example.kl',
            '/tmp/output.s',
            [],
            [],
        );
        expect(args[0]).toBe('asm');
        expect(args.slice(-2)).toEqual(['--soft-float', '/tmp/example.kl']);
    });

    it('passes no library flags to a linked build', () => {
        const args = makeCompiler().orderArguments(
            ['build', '-o', 'output.s'],
            '/tmp/example.kl',
            ['-I/lib/include'],
            ['-DLIB'],
            ['-L./lib'],
            ['-lm'],
            ['--soft-float'],
            ['/lib/libx.a'],
        );
        expect(args).toEqual(['build', '-o', 'output.s', '--soft-float', '/tmp/example.kl']);
    });
});

describe('Keel assembly with the library filter', () => {
    // keel asm -g of example.kl, which prints a string of its own and calls greet() from
    // greet.kl, a #use'd file with a string and a global of its own. With -g, keel marks
    // each constant's and global's label with `# keel .loc`, naming the function that
    // uses it or the global's declaration; KeelCompiler.processAsm makes those .loc.
    const fixture = keelDataSources(fs.readFileSync(path.join(import.meta.dirname, 'keel', 'library-data.s'), 'utf8'));
    const filters = {libraryCode: true, directives: true, labels: true, commentOnly: true};
    const text = new AsmParser().process(fixture, filters).asm.map(line => line.text);

    it("keeps the user's code and data", () => {
        expect(text).toContain('main:');
        expect(text).toContain('.Lstr1:');
    });

    it('hides library functions and the data only they use', () => {
        expect(text.some(line => line?.startsWith('void___greet___void:'))).toBe(false);
        expect(text).not.toContain('.Lstr3:');
        expect(text.some(line => line?.includes('global_a2_ne_u8___mark'))).toBe(false);
    });
});
