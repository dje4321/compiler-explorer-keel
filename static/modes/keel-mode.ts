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

import * as monaco from 'monaco-editor';

function definition(): monaco.languages.IMonarchLanguage {
    return {
        defaultToken: 'invalid',

        // The reserved words of keel's lexer.
        keywords: [
            'asm',
            'block',
            'branch',
            'break',
            'callconv',
            'comptime',
            'else',
            'enum',
            'extern',
            'fn',
            'goto',
            'if',
            'lock',
            'let',
            'mut',
            'noalias',
            'reg',
            'return',
            'struct',
            'switch',
            'template',
            'while',
        ],

        // Words that are keywords only where they start a construct, and names elsewhere.
        contextualKeywords: ['address', 'assembly', 'global', 'layout', 'ops', 'registers'],

        typeKeywords: ['Bool', 'any', 'comptime_float', 'comptime_int', 'never', 'void'],

        // Byte orders, written before a type: `be u32`.
        orders: ['be', 'le', 'ne'],

        constants: ['false', 'true'],

        operators: [
            '=',
            '==',
            '!=',
            '<',
            '<=',
            '>',
            '>=',
            '+',
            '-',
            '*',
            '/',
            '%',
            '&',
            '|',
            '^',
            '~',
            '!',
            '&&',
            '||',
            '<<',
            '>>',
            '->',
        ],

        symbols: /[=><!~&|+\-*/^%]+/,

        escapes: /\\(?:[nrt0\\"']|x[0-9a-fA-F]{2})/,

        tokenizer: {
            root: [
                // Built-ins and bodyless operations: @copy, @deref, @asm.
                [/@[a-zA-Z_]\w*/, 'annotation'],

                // Attributes run to the end of the line: #use lib/x64.
                [/#.*$/, 'meta'],

                // Integer and float types of any width: u8, i64, u17, f80.
                [/\b[iu]\d+\b/, 'type'],
                [/\bf(?:16|32|64|80|128)\b/, 'type'],

                [/[a-z_]\w*(?=\s*\()/, 'constant'],

                [
                    /[a-zA-Z_]\w*/,
                    {
                        cases: {
                            '@keywords': 'keyword',
                            '@contextualKeywords': 'keyword',
                            '@typeKeywords': 'type',
                            '@orders': 'keyword',
                            '@constants': 'constant',
                            '[A-Z]\\w*': 'type.identifier',
                            '@default': 'identifier',
                        },
                    },
                ],

                {include: '@whitespace'},

                [/[{}()[\]]/, '@brackets'],
                [
                    /@symbols/,
                    {
                        cases: {
                            '@operators': 'operator',
                            '@default': '',
                        },
                    },
                ],

                [/\d[\d_]*\.\d[\d_]*([eE][-+]?\d+)?/, 'number.float'],
                [/0[xX][0-9a-fA-F_]+/, 'number.hex'],
                [/0[oO][0-7_]+/, 'number.octal'],
                [/0[bB][01_]+/, 'number.binary'],
                [/\d[\d_]*/, 'number'],

                [/[,.:]/, 'delimiter'],

                [/"([^"\\]|\\.)*$/, 'string.invalid'],
                [/"/, 'string', '@string'],

                [/'[^\\']'/, 'string'],
                [/(')(@escapes)(')/, ['string', 'string.escape', 'string']],
                [/'/, 'string.invalid'],
            ],

            whitespace: [
                [/[ \t\r\n]+/, 'white'],
                [/\/\/.*$/, 'comment'],
            ],

            string: [
                [/[^\\"]+/, 'string'],
                [/@escapes/, 'string.escape'],
                [/\\./, 'string.escape.invalid'],
                [/"/, 'string', '@pop'],
            ],
        },
    };
}

monaco.languages.register({id: 'keel'});
monaco.languages.setMonarchTokensProvider('keel', definition());
