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

import type {PreliminaryCompilerInfo} from '../../types/compiler.interfaces.js';
import type {ParseFiltersAndOutputOptions} from '../../types/features/filters.interfaces.js';
import {BaseCompiler} from '../base-compiler.js';
import {CompilationEnvironment} from '../compilation-env.js';

// Keel always needs a target triple; a compiler entry names the one it is for with
// compiler.<id>.target.
const DEFAULT_TARGET = 'x86_64-linux-none';

// With -g, keel marks each constant and global it writes with the source line of the
// function that uses it, or of its declaration: a comment, `# keel .loc FILE LINE COLUMN`,
// right after the label, as GAS would warn of a .loc with no instruction after it. As a
// .loc, the parser files the data with its function, and the library filter hides data
// only library code uses, label and all.
const dataSource = /^(\s*)# keel (\.loc\s.*)$/gm;

export function keelDataSources(asm: string): string {
    return asm.replace(dataSource, '$1$2');
}

// keel's command line is `keel COMMAND [flags] FILE`: `asm` prints the assembly of the
// file's functions and what they use, `build` links an executable, and `build
// --compile-only` writes an object file. Neither asm nor an object file needs an entry
// point, so a few functions on their own compile; an executable needs the target's.
export class KeelCompiler extends BaseCompiler {
    static get key() {
        return 'keel';
    }

    protected readonly target: string;
    protected readonly binutils: string | undefined;

    constructor(info: PreliminaryCompilerInfo, env: CompilationEnvironment) {
        super(info, env);
        this.target = this.compilerProps<string>(`compiler.${this.compiler.id}.target`) || DEFAULT_TARGET;
        // Where as, ld and objcopy are when they are not on PATH: only build runs them.
        this.binutils = this.compilerProps<string>(`compiler.${this.compiler.id}.binutils`) || undefined;
    }

    override async processAsm(result, filters: ParseFiltersAndOutputOptions, options: string[]) {
        if (typeof result.asm === 'string') result.asm = keelDataSources(result.asm);
        return super.processAsm(result, filters, options);
    }

    static namesTarget(userOptions: string[] = []): boolean {
        return userOptions.some(
            option =>
                option === '-t' ||
                option === '--target' ||
                option.startsWith('--target=') ||
                (option.startsWith('-t') && !option.startsWith('--')),
        );
    }

    override optionsForFilter(
        filters: ParseFiltersAndOutputOptions,
        outputFilename: string,
        userOptions?: string[],
    ): string[] {
        const build = filters.binary || filters.binaryObject;
        const options = [build ? 'build' : 'asm'];
        // The user may pick another target in the options box; keel refuses two.
        if (!KeelCompiler.namesTarget(userOptions)) options.push('--target', this.target);
        options.push('-g', '-o', this.filename(outputFilename));
        if (filters.binaryObject && !filters.binary) options.push('--compile-only');
        if (build && this.binutils) options.push('--binutils', this.binutils);
        return options;
    }

    // Keel has no CE libraries, and keel refuses the C compilers' -I, -L and -l flags.
    override orderArguments(
        options: string[],
        inputFilename: string,
        libIncludes: string[],
        libOptions: string[],
        libPaths: string[],
        libLinks: string[],
        userOptions: string[],
        staticLibLinks: string[],
    ): string[] {
        return options.concat(userOptions, [this.filename(inputFilename)]);
    }
}
