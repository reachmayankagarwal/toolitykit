export interface Release {
	version: string;
	since: string;
	features: string[];
	fixes: string[];
	technical: string[];
}

export const RELEASES: Release[] = [
	{
		version: '0.1.0',
		since: '0.0.0',
		features: [
			'Welcome to Toolitykit: free tools for files, images, PDFs, colour, text and code, all running in your browser.',
			'A new name, logo and look for the home page, share cards and onboarding.',
			'Licenses page: every open source project and asset Toolitykit uses, with its license.',
		],
		fixes: [
			'Links, credits and share cards now point at Toolitykit instead of third-party sites.',
		],
		technical: [
			'Licensed under AGPL-3.0-or-later. The footer links to the exact source of the running version.',
			'CI checks lint, types, tests and the license of every dependency.',
		],
	},
];
