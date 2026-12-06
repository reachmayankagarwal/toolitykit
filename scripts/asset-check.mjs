// Fails if tracked files include artwork, fonts or models we removed because
// their licenses do not allow reuse here. Keeps them from coming back in a merge.
import { execFileSync } from 'node:child_process';

const BANNED = [
	/^public\/(heroes|art|tiles|backdrops|stickers|characters|magazine|elsewhere|install)\//,
	/^public\/substrata\/(onboarding|mascots)\//,
	/^assets\/(art|heroes)\//,
	/^public\/delphi[^/]*\.(png|jpe?g|webp|svg)$/,
	/^assets\/og\/(hero\.png|mark\.jpg)$/,
	/fluowrite/i,
	/rmbg/i,
];

const files = execFileSync('git', ['ls-files'], { encoding: 'utf8' })
	.split('\n')
	.filter(Boolean);
const bad = files.filter((f) => BANNED.some((re) => re.test(f)));

// The RMBG-1.4 model is non-commercial; make sure no code points at it.
let refs = '';
try {
	refs = execFileSync(
		'git',
		['grep', '-il', '-e', 'briaai', '-e', 'RMBG-1', '--', 'app', 'scripts'],
		{ encoding: 'utf8' },
	);
} catch {
	// git grep exits 1 when nothing matches
}
bad.push(
	...refs
		.split('\n')
		.filter((f) => f && f !== 'scripts/asset-check.mjs')
		.map((f) => `${f} (references RMBG)`),
);

if (bad.length) {
	console.error('Restricted assets found:');
	for (const f of bad) console.error(`  ${f}`);
	process.exitCode = 1;
} else {
	console.log(`Asset check passed (${files.length} files).`);
}
