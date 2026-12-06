import Component from '@glimmer/component';
import { cached, tracked } from '@glimmer/tracking';
import { fn } from '@ember/helper';
import { on } from '@ember/modifier';
import { service } from '@ember/service';
import { modifier } from 'ember-modifier';
import { LinkTo } from '@ember/routing';
import type RouterService from '@ember/routing/router-service';
import CanonButton from 'delphicanon/components/canon-button';
import CanonDialog from 'delphicanon/components/canon-dialog';
import CanonHeading from 'delphicanon/components/canon-heading';
import CanonSidebar from 'delphicanon/components/canon-sidebar';
import CanonSidebarRow from 'delphicanon/components/canon-sidebar-row';
import { IconSvg } from 'delphitools-v2/components/icon';
import './app-sidebar.css';
import AboutBody from 'delphitools-v2/components/about-delphitools';
import { toolCategories, featuredTools } from 'delphitools-v2/lib/tools';
import type { Tool, ToolCategory } from 'delphitools-v2/lib/tools';
import { matchesQuery } from 'delphitools-v2/lib/tool-search';
import { COMMIT_SHA, PRIDE, VERSION } from 'delphitools-v2/lib/build-flags';
import type SidebarService from 'delphitools-v2/services/sidebar';

const PAGES = [
	{ name: 'Home', icon: 'home', href: '/' },
	{ name: 'Substrata', icon: 'substrata', href: '/editor' },
	{ name: 'Errata', icon: 'errata', href: '/errata' },
	{ name: 'Workflows', icon: 'workflow', href: '/workflows' },
	{ name: 'Experiments', icon: 'flask-conical', href: '/experiments' },
];

const SIDEBAR_CATEGORIES: ToolCategory[] = toolCategories.map((cat) => ({
	...cat,
	tools: cat.tools
		.filter((t) => !PAGES.some((page) => page.href === t.href))
		.sort(
			(a, b) =>
				Number(!!b.atlas) - Number(!!a.atlas) ||
				a.name.localeCompare(b.name),
		),
}));

interface NavRowSignature {
	Args: {
		name: string;
		icon?: string;
		href: string;
		external?: boolean;
		description?: string;
		current?: boolean;
	};
	Element: HTMLElement;
}

class NavRow extends Component<NavRowSignature> {
	@service declare router: RouterService;

	get selected() {
		return (
			this.args.current ??
			this.router.currentURL?.split('?')[0] === this.args.href
		);
	}

	get detail() {
		return this.selected ? this.args.description : undefined;
	}

	go = (event: MouseEvent) => {
		if (
			this.args.external ||
			event.button !== 0 ||
			event.metaKey ||
			event.ctrlKey ||
			event.shiftKey ||
			event.altKey
		)
			return;
		event.preventDefault();
		void this.router.transitionTo(this.args.href);
	};

	<template>
		{{#if @external}}
			<CanonSidebarRow
				@title={{@name}}
				@icon={{component IconSvg name=@icon}}
				@href={{@href}}
				target="_blank"
				rel="noopener noreferrer"
			/>
		{{else}}
			<CanonSidebarRow
				@title={{@name}}
				@icon={{if
					@icon
					(component IconSvg name=@icon)
				}}
				@href={{@href}}
				@selected={{this.selected}}
				@onClick={{this.go}}
				...attributes
			/>
			{{#if this.detail}}
				<p class="dt-nav-detail">{{this.detail}}</p>
			{{/if}}
		{{/if}}
	</template>
}

export default class AppSidebar extends Component {
	@service declare router: RouterService;
	@service declare sidebar: SidebarService;

	@tracked toolSearch = '';
	@tracked aboutOpen = false;

	openAbout = (event: MouseEvent) => {
		(event.currentTarget as HTMLElement).focus();
		this.aboutOpen = true;
	};

	closeAbout = () => {
		this.aboutOpen = false;
	};

	pride = PRIDE;
	commitSha = COMMIT_SHA;
	pages = PAGES;

	get search() {
		return this.toolSearch;
	}

	get query() {
		return this.search.toLowerCase();
	}

	get featured(): Tool[] {
		return featuredTools.filter((t) => matchesQuery(t, this.query));
	}

	@cached
	get categories(): ToolCategory[] {
		return SIDEBAR_CATEGORIES.flatMap((cat) => {
			const tools = cat.tools.filter((t) =>
				matchesQuery(t, this.query),
			);
			return tools.length > 0 ? [{ ...cat, tools }] : [];
		});
	}

	get empty() {
		return (
			this.query.length > 0 &&
			this.featured.length === 0 &&
			this.categories.length === 0
		);
	}

	shortcut = navigator.platform.startsWith('Mac') ? '⌘K' : 'Ctrl K';

	onSearch = (event: Event) => {
		this.toolSearch = (event.target as HTMLInputElement).value;
	};

	clearSearch = () => {
		this.toolSearch = '';
	};

	searchKey = modifier((input: HTMLInputElement) => {
		const keydown = (event: KeyboardEvent) => {
			if (
				event.defaultPrevented ||
				!(event.metaKey || event.ctrlKey) ||
				event.key.toLowerCase() !== 'k'
			)
				return;
			event.preventDefault();
			this.sidebar.setOpen(true);
			requestAnimationFrame(() => {
				input.focus();
				input.select();
			});
		};
		window.addEventListener('keydown', keydown);
		return () => window.removeEventListener('keydown', keydown);
	});

	<template>
		<CanonSidebar
			class="dt-sidebar"
			@compact={{true}}
			@collapsed={{false}}
			aria-label="Main"
		>
			<:hero>
				<div class="dt-sidebar-hero">
						<LinkTo
							@route="index"
							class="dt-brand"
						>
							<img
								src="/toolitykit-64.png"
								width="64"
								height="64"
								alt=""
								class="dt-brand-logo
									{{if
										this.pride
										'pride-ring'
									}}"
							/>
							<span
								class="dt-brand-text"
							>
								<span
									class="dt-brand-name
										{{if
											this.pride
											'pride-wordmark'
										}}"
								>
									Toolitykit
								</span>
								<span
									class="dt-brand-sub"
								>
									<span
										class="dt-brand-tagline
											{{if
												this.pride
												'pride-tagline'
											}}"
									>
										{{#if
											this.pride
										}}trans
											rights{{else}}free
											tools{{/if}}
									</span>
									<span
										class="dt-brand-sha"
										title="Build commit"
									>
										v{{VERSION}}
										·
										{{this.commitSha}}
									</span>
								</span>
							</span>
						</LinkTo>
					<div class="dt-search">
						<IconSvg @name="search" />
						<input
							type="search"
							class="dt-search-input"
							placeholder="Search tools..."
							aria-label="Search tools"
							value={{this.search}}
							{{on
								"input"
								this.onSearch
							}}
							{{this.searchKey}}
						/>
						{{#if this.search}}
							<button
								type="button"
								class="dt-search-clear"
								aria-label="Clear search"
								{{on
									"click"
									this.clearSearch
								}}
							>
								<IconSvg
									@name="x"
								/>
							</button>
						{{else}}
							<kbd
								class="dt-search-key"
							>{{this.shortcut}}</kbd>
						{{/if}}
					</div>
				</div>
			</:hero>
			<:default>
					{{#unless this.query}}
						{{#each this.pages as |page|}}
							<NavRow
								@name={{page.name}}
								@icon={{page.icon}}
								@href={{page.href}}
							/>
						{{/each}}
					{{/unless}}

					{{#if this.empty}}
						<output
							class="dt-nav-empty"
							aria-live="polite"
						>No tools found</output>
					{{/if}}

					{{#if this.featured.length}}
						<CanonHeading
							@text="Greatest Hits"
						/>
						{{#each
							this.featured
							as |tool|
						}}
							<NavRow
								@name={{tool.name}}
								@icon={{tool.icon}}
								@href={{tool.href}}
								@description={{tool.description}}
							/>
						{{/each}}
					{{/if}}

					{{#each this.categories as |category|}}
						<CanonHeading
							@text={{category.name}}
						/>
						{{#each
							category.tools
							as |tool|
						}}
							<NavRow
								@name={{tool.name}}
								@icon={{tool.icon}}
								@href={{tool.href}}
								@external={{tool.external}}
								@description={{tool.description}}
							/>
						{{/each}}
					{{/each}}

					{{#unless this.query}}
						<CanonHeading
							@text="Toolitykit"
						/>
						<CanonSidebarRow
							@title="About"
							@icon={{component
								IconSvg
								name="info"
							}}
							{{on
								"click"
								this.openAbout
							}}
						/>
						<CanonDialog
							class="dt-about"
							@open={{this.aboutOpen}}
							@title="About Toolitykit"
							@onClose={{this.closeAbout}}
						>
							<:default>
								<AboutBody />
							</:default>
							<:footer as |close|>
								<CanonButton
									@text="Close"
									@onClick={{fn
										close
										""
									}}
								/>
							</:footer>
						</CanonDialog>
						<NavRow
							@name="Privacy"
							@icon="shield-check"
							@href="/privacy"
						/>
						<NavRow
							@name="Licenses"
							@icon="scale"
							@href="/licenses"
						/>
					{{/unless}}
			</:default>
		</CanonSidebar>
	</template>
}
