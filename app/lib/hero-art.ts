export interface HeroArt {
	src: string;
	srcDark?: string;
	artist?: string;
	url?: string;
}

// Toolitykit's own hero; add more here to turn the shuffle back on
export const HERO_ART: HeroArt[] = [
	{ src: '/hero/toolitykit.svg', srcDark: '/hero/toolitykit-dark.svg' },
];
