import Component from '@glimmer/component';
import { service } from '@ember/service';
import type RouterService from '@ember/routing/router-service';
import type FlowService from 'delphitools-v2/services/flow';
import type SidebarService from 'delphitools-v2/services/sidebar';
import type ThemeService from 'delphitools-v2/services/theme';
import { pageTitle } from 'ember-page-title';
import CanonButton from 'delphicanon/components/canon-button';
import CanonToast from 'delphicanon/components/canon-toast';
import AppSidebar from 'delphitools-v2/components/app-sidebar';
import { on } from '@ember/modifier';
import { LinkTo } from '@ember/routing';
import ColourNotationSelector from 'delphitools-v2/components/colour-notation-selector';
import FlowState from 'delphitools-v2/components/flow-state';
import { IconSvg } from 'delphitools-v2/components/icon';
import {
	getToolById,
	getCategoryByToolId,
} from 'delphitools-v2/lib/tools';
import AppFooter from 'delphitools-v2/components/app-footer';

const PAGES: Record<
	string,
	{ title: string; icon: string; description?: string }
> = {
	index: { title: 'Home', icon: 'home' },
	editor: {
		title: 'Substrata',
		icon: 'substrata',
		description: 'Image editor',
	},
	errata: {
		title: 'Errata',
		icon: 'errata',
		description: 'Document editor',
	},
	workflows: { title: 'Workflows', icon: 'workflow' },
	experiments: { title: 'Experiments', icon: 'flask-conical' },
	licenses: { title: 'Licenses', icon: 'scale' },
};

export default class ApplicationTemplate extends Component {
	@service declare router: RouterService;
	@service declare flow: FlowService;
	@service declare sidebar: SidebarService;
	@service declare theme: ThemeService;

	get isHome() {
		return this.router.currentRouteName === 'index';
	}

	/** Full-height editors: they fill the page under the top bar. */
	get isEditor() {
		return ['editor', 'errata'].includes(
			this.router.currentRouteName ?? '',
		);
	}

	get isBare() {
		return [
			'workflow',
			'not-found',
			'privacy',
		].includes(this.router.currentRouteName ?? '');
	}

	get toolId(): string | undefined {
		if (this.router.currentRouteName !== 'tools.tool')
			return undefined;
		return this.router.currentRoute?.params?.['tool_id'] as
			string | undefined;
	}

	get page(): { title: string; icon: string; description?: string } {
		const route = this.router.currentRouteName ?? '';
		const tool = this.toolId ? getToolById(this.toolId) : undefined;
		if (tool)
			return {
				title: tool.name,
				icon: tool.icon,
				description: tool.description,
			};
		return (
			PAGES[route] ?? {
				title: 'Toolitykit',
				icon: 'layout-grid',
			}
		);
	}

	get showsNotation() {
		const id = this.toolId;
		return (
			!!id &&
			getCategoryByToolId(id)?.name === 'Colour' &&
			id !== 'colour-converter'
		);
	}

	<template>
		{{pageTitle "Toolitykit"}}

		{{#if this.isBare}}
			{{outlet}}
		{{else}}
			<a href="#main-content" class="dt-skip">Skip to main
				content</a>

			<div
				class="dt-frame
					{{if this.sidebar.open 'is-open'}}"
			>
				<div
					id="dt-drawer"
					class="dt-drawer"
					inert={{if
						this.sidebar.open
						false
						true
					}}
				>
					<AppSidebar />
				</div>
				<div class="dt-sheet">
					<header class="dt-bar">
						<button
							type="button"
							class="dt-bar-home dt-bar-menu"
							aria-label="Menu"
							title="Menu"
							aria-expanded={{if this.sidebar.open "true" "false"}}
							aria-controls="dt-drawer"
							{{on "click" this.sidebar.toggle}}
						>
							<IconSvg @name="hamburger" />
						</button>
						{{#unless this.isHome}}
							<LinkTo
								@route="index"
								class="dt-bar-home"
								aria-label="Home"
								title="Home"
							>
								<IconSvg @name="home" />
							</LinkTo>
						{{/unless}}
						<span class="dt-bar-heading">
							<span
								class="dt-bar-title"
							>{{this.page.title}}</span>
							{{#if
								this.page.description
							}}
								<span
									class="dt-bar-detail"
								>{{this.page.description}}</span>
							{{/if}}
						</span>
						{{#if this.showsNotation}}
							<ColourNotationSelector
							/>
						{{/if}}
						<CanonButton
							class="dt-bar-pref"
							@kind="cell"
							@label="Toggle font"
							@icon={{component
								IconSvg
								name="type"
							}}
							@onClick={{this.theme.toggleFont}}
						/>
						<CanonButton
							class="dt-bar-pref"
							@kind="cell"
							@label="Toggle theme"
							@icon={{component
								IconSvg
								name=(if
									this.theme.dark
									"sun"
									"moon"
								)
							}}
							@onClick={{this.theme.toggle}}
						/>
					</header>
					<FlowState />
					<main
						id="main-content"
						tabindex="-1"
						class="dt-main
							{{if this.isEditor 'is-editor'}}
							{{if
								this.flow.finale
								'is-behind'
							}}"
						inert={{if
							this.flow.finale
							true
						}}
						{{this.flow.main}}
					>
						{{outlet}}
						{{#unless this.isEditor}}
							<AppFooter />
						{{/unless}}
					</main>
					<CanonToast />
				</div>
			</div>
		{{/if}}
	</template>
}
