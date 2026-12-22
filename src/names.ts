/**
 * JP ROM names, split by ROM bank.
 *
 * Each `jp/names/bankNN.json` maps decimal ROM addresses to label names,
 * where NN is the two-digit hex bank (bank = floor(address / 65536)).
 * Romancing SaGa is LoROM, so one names bank holds two 32 KB SNES banks.
 *
 * Unlike `notes/`, names are required to extract and rebuild the ROM, so they
 * must be bundled into the published package. That rules out filesystem
 * discovery: every bank file is imported explicitly here and merged into the
 * flat address -> name dictionary the engine expects.
 *
 * Do not edit by hand: `npm run names -- <spec.json>` adds / renames names and,
 * for a bank that has no file yet, creates `jp/names/bankNN.json` and adds the
 * import and array entry below.
 */
import bank00 from '../jp/names/bank00.json' with { type: 'json' };
import bank02 from '../jp/names/bank02.json' with { type: 'json' };
import bank03 from '../jp/names/bank03.json' with { type: 'json' };
import bank04 from '../jp/names/bank04.json' with { type: 'json' };
import bank05 from '../jp/names/bank05.json' with { type: 'json' };
import bank06 from '../jp/names/bank06.json' with { type: 'json' };
import bank07 from '../jp/names/bank07.json' with { type: 'json' };
import bank08 from '../jp/names/bank08.json' with { type: 'json' };
import bank09 from '../jp/names/bank09.json' with { type: 'json' };
import bank0A from '../jp/names/bank0A.json' with { type: 'json' };
import bank0B from '../jp/names/bank0B.json' with { type: 'json' };
import bank0C from '../jp/names/bank0C.json' with { type: 'json' };
import bank0D from '../jp/names/bank0D.json' with { type: 'json' };
import bank0E from '../jp/names/bank0E.json' with { type: 'json' };
import bank0F from '../jp/names/bank0F.json' with { type: 'json' };
import bank01 from '../jp/names/bank01.json' with { type: 'json' };

const bankNames: Record<string, string>[] = [
    bank00,
    bank02,
    bank03,
    bank04,
    bank05,
    bank06,
    bank07,
    bank08,
    bank09,
    bank0A,
    bank0B,
    bank0C,
    bank0D,
    bank0E,
    bank0F,
    bank01,
];

export const names: Record<string, string> = Object.assign({}, ...bankNames);
