[% server:prepare_decpayd_addons_mvcfragmentvars_currentroute %]
[% server:if_globaldiscountactive %]
    <div id="mainheader2"
        class="zn-global-discount default-global-discount"
        data-discount-expiry="[% server:value_isunlimited_expirytimestamp_data_discount_expiry %]">
        [% text:all_products %] <strong>%[% server:value_globaldiscount %] [% text:discount_uppercase %]</strong>
    </div>
[% server:end_globaldiscountactive %]
<div class="ovrix-masthead">
<div class="ovrix-nav-slot">
<nav class="zn-navbar navbar navbar-expand-xl border-bottom sticky-top" id="zonely_header">
    <div class="container-xxl d-flex align-items-center gap-3">
        <button class="mobile-menu-toggle navbar-toggler"
            id="mobileMenuToggle"
            type="button"
            data-bs-toggle="offcanvas"
            data-bs-target="#mobileNavbarMenu"
            aria-controls="mobileNavbarMenu"
            aria-expanded="false"
            aria-label="[% text:open_menu %]">
            <svg class="feather feather-menu" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="menu" focusable="false" aria-hidden="true"><line x1="3" y1="12" x2="21" y2="12"></line><line x1="3" y1="6" x2="21" y2="6"></line><line x1="3" y1="18" x2="21" y2="18"></line></svg>
        </button>

        <div class="offcanvas-xl offcanvas-start align-self-stretch" id="mobileNavbarMenu" tabindex="-1" aria-labelledby="developer-mobile-menu-title">
            <div class="offcanvas-header">
                <h2 class="offcanvas-title h5" id="developer-mobile-menu-title">[% t "Menü" %]</h2>
                <button type="button" class="btn-close" data-bs-dismiss="offcanvas" data-bs-target="#mobileNavbarMenu" aria-label="[% t "Kapat" %]"></button>
            </div>
            <div class="offcanvas-body d-xl-flex align-items-xl-center gap-3">

            [% server:loop_parents_as_parent %]

                [% server:prepare_parentid_haschildren_parentlink_routekey_active_currentroute %]

                [% server:if_haschildren %]
                    <div class="nav-item-mega pages-mega position-relative">
                        <a class="nav-link d-flex align-items-center gap-2 zn-nav-link pages-trigger[% server:value_active_css_class %]" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            [% server:value_parent_icon_parent_title %] <span>[% server:value_parent_title %]</span>
                            <svg class="feather feather-chevron-down mega-indicator" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="chevron-down" focusable="false" aria-hidden="true"><polyline points="6 9 12 15 18 9"></polyline></svg>
                        </a>

                        <div class="mega-menu dropdown-menu p-3">
                            <div class="mega-menu-title d-flex justify-content-between align-items-center pb-2 mb-2 border-bottom">
                                <strong>[% server:value_parent_title_primary %]</strong>
                                <svg class="feather feather-layers" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="layers" focusable="false" aria-hidden="true"><polygon points="12 2 2 7 12 12 22 7 12 2"></polygon><polyline points="2 17 12 22 22 17"></polyline><polyline points="2 12 12 17 22 12"></polyline></svg>
                            </div>

                            <div class="mega-grid row row-cols-1 row-cols-md-2 g-2">

                                [% server:loop_childmap_parentid_as_child %]

                                    [% server:prepare_ismodal_childhref %]
                                    <div class="col"><a class="mega-link dropdown-item d-flex align-items-center gap-2"
                                        href="[% server:value_childhref_url %]"
                                        [% server:value_child_id_child_target %]>
                                        <span class="mega-icon">[% server:value_child_icon_child_title %]</span>
                                        <span>
                                            <strong>[% server:value_child_title %]</strong>

                                            [% server:if_not_empty_child_description %]
                                                <small>[% server:value_child_description %]</small>

                                            [% server:end_not_empty_child_description %]
                                        </span>
                                    </a></div>

                                [% server:end_childmap_parentid_as_child %]
                            </div>
                        </div>
                    </div>

                [% server:else_haschildren %]
                    <a class="nav-link d-flex align-items-center gap-2 zn-nav-link[% server:value_active %]"
                        href="[% server:value_parentlink_url %]"
                        target="[% server:value_parent_target %]"
                        [% server:value_parent_modal_attrs %] [% server:value_parent_full_navigation %]>
                        [% server:value_parent_icon_parent_title_primary %] <span>[% server:value_parent_title_tertiary %]</span>
                    </a>

                [% server:end_haschildren %]

            [% server:end_parents_as_parent %]
            </div>
        </div>

        <div class="d-flex align-items-center gap-1 flex-shrink-0 ms-auto ovrix-nav-dock">

            [% server:prepare_host_issandbox %]

            
            <div class="nav-action">
                <button class="nav-profile btn btn-sm"
                    type="button"
                    id="zonely_header_user_menu_toggle"
                    style="display:none!important;">
                    <span class="profile-avatar avatar-stack" id="userAvatarStack">
                        <img id="userimg" class="avatar-img" alt="">
                    </span>
                    <span class="profile-name" id="usernamees"></span>
                </button>

                <div class="nav-popover profile-popover" id="developer-account-menu">
                    <div class="profile-popover-head">
                        <span class="profile-avatar avatar-stack">
                            <img class="avatar-img" data-profile-popover-avatar alt="">
                        </span>
                        <strong data-profile-popover-name></strong>
                    </div>
                    <div class="developer-account-balance" hidden>
                        <div><span class="small text-body-secondary">[% t "Kredi Bakiyesi" %]</span><strong data-header-credit aria-live="polite"></strong></div>
                        <a class="btn btn-primary btn-sm" data-header-credit-link hidden></a>
                    </div>
                    <div id="permissionpages" class="profile-permissions"></div>
                </div>
            </div>

            [% server:if_addons_notifications_equal %]
                <div class="nav-action">
                    <button class="nav-icon developer-unread-toggle zonely_notification"
                        id="zonely_activities_toggle"
                        type="button"
                        style="display:none;"
                        aria-label="[% text:notifications %]"
                        data-tooltip="[% text:notifications %]">
                        <svg class="feather feather-bell" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="bell" focusable="false" aria-hidden="true"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path><path d="M13.73 21a2 2 0 0 1-3.46 0"></path></svg>
                        <span class="bildiri_main nav-badge-slot" aria-live="polite"></span>
                    </button>
                    <div class="nav-popover">
                        <div class="popover-title">[% text:notifications_latest_five %]</div>
                        <div class="beta_main popover-dynamic">[% text:loading %]</div>
                        <a class="popover-footer-link" href="/profile/notifications">[% text:view_all %]</a>
                    </div>
                </div>

            [% server:end_addons_notifications_equal %]

            [% server:if_addons_inboxes_equal %]
                <div class="nav-action inbox-action">
                    <button class="nav-icon developer-unread-toggle zonely_notification_sender"
                        id="zonely_activities_toggle_sender"
                        type="button"
                        style="display:none;"
                        aria-label="[% text:inbox %]"
                        data-tooltip="[% text:inbox %]">
                        <svg class="feather feather-mail" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="mail" focusable="false" aria-hidden="true"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                        <span class="bildiri_main_sender nav-badge-slot" aria-live="polite"></span>
                    </button>
                    <div class="nav-popover">
                        <div class="popover-title">[% text:inbox_latest_five %]</div>
                        <div class="beta_main_sender popover-dynamic">[% text:loading %]</div>
                        <a class="popover-footer-link" href="/profile/mail">[% text:view_all %]</a>
                    </div>
                </div>

            [% server:end_addons_inboxes_equal %]
            <div class="nav-action">
                <button class="nav-icon cartCreate btn btn-outline-secondary btn-sm" type="button" aria-label="[% text:cart %]" data-tooltip="[% text:cart %]">
                    <svg class="feather feather-shopping-cart" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="shopping-cart" focusable="false" aria-hidden="true"><circle cx="9" cy="21" r="1"></circle><circle cx="20" cy="21" r="1"></circle><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path></svg>
                    <span id="shopping-cart-symbol" data-zonely-cart-count aria-live="polite" aria-atomic="true"></span>
                </button>
            </div>

            <a href="[% server:value_loginurl_url %]"
                class="nav-icon"
                id="loginButtonHeader"
                style="display:none!important;"
                aria-label="[% text:login %]"
                data-tooltip="[% text:login %]"
                [% server:value_spaallowed %]>
                <svg class="feather feather-log-in" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="log-in" focusable="false" aria-hidden="true"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"></path><polyline points="10 17 15 12 10 7"></polyline><line x1="15" y1="12" x2="3" y2="12"></line></svg>
            </a>

            [% server:if_loginurl_equal_login_getsettings_registerstatus_equal_addons %]
                <a href="/register"
                    id="loginButtonRegister"
                    class="nav-icon"
                    style="display:none!important;"
                    aria-label="[% text:registration %]"
                    data-tooltip="[% text:registration %]">
                    <svg class="feather feather-user-plus" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="user-plus" focusable="false" aria-hidden="true"><path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="8.5" cy="7" r="4"></circle><line x1="20" y1="8" x2="20" y2="14"></line><line x1="23" y1="11" x2="17" y2="11"></line></svg>
                </a>

            [% server:end_loginurl_equal_login_getsettings_registerstatus_equal_addons %]
            <button class="nav-icon theme-toggle btn btn-outline-secondary btn-sm" id="themeToggle" type="button" aria-label="[% text:theme %]" data-tooltip="[% text:theme %]">
                <span class="moon-icon theme-icon-light" aria-hidden="true"><svg class="feather feather-moon" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="moon" focusable="false" aria-hidden="true"><path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path></svg></span>
                <span class="sun-icon theme-icon-dark" aria-hidden="true"><svg class="feather feather-sun" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="sun" focusable="false" aria-hidden="true"><circle cx="12" cy="12" r="5"></circle><line x1="12" y1="1" x2="12" y2="3"></line><line x1="12" y1="21" x2="12" y2="23"></line><line x1="4.22" y1="4.22" x2="5.64" y2="5.64"></line><line x1="18.36" y1="18.36" x2="19.78" y2="19.78"></line><line x1="1" y1="12" x2="3" y2="12"></line><line x1="21" y1="12" x2="23" y2="12"></line><line x1="4.22" y1="19.78" x2="5.64" y2="18.36"></line><line x1="18.36" y1="5.64" x2="19.78" y2="4.22"></line></svg></span>
            </button>
        </div>
    </div>
</nav>
</div>
[% server:if_addons_ingame_equal %]
    <header class="zn-header ovrix-hero"

        [% server:if_headerbgurl_not_equal %]
        data-header-background style="--zn-header-image:url('[% server:value_headerbgurl %]');"

        [% server:end_headerbgurl_not_equal %]
        >
        <div class="container-xxl header-stage py-3">
            <div class="header-composition d-grid align-items-center gap-3">
                <a href="#"
                    class="header-status left copy-ip"
                    data-ip="[% server:value_serverip_data_ip %]"
                    data-copy-message="[% text:ip_address_copied %]"
                    data-launcher-title="[% text:launcher_download %]">
                    <span class="status-icon player" aria-hidden="true"><svg class="feather feather-server" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="server" focusable="false" aria-hidden="true"><rect x="2" y="2" width="20" height="8" rx="2" ry="2"></rect><rect x="2" y="14" width="20" height="8" rx="2" ry="2"></rect><line x1="6" y1="6" x2="6.01" y2="6"></line><line x1="6" y1="18" x2="6.01" y2="18"></line></svg></span>
                    <span>
                        <span class="status-label">[% text:server_status %]</span>
                        <strong class="status-title">
                            <span data-players="[% server:value_serverip_data_players %]"[% server:attr_gtavi_players_ready %]>[% server:value_gtavi_players %]</span>
                            <span class="status-unit">[% text:player_active_uppercase %]</span></strong>
                        <span class="status-sub">[% server:value_serverip %]</span>
                    </span>
                </a>

                <a href="/" id="zonelyLogo" class="header-logo-wrap text-decoration-none" aria-label="[% server:value_teamname_aria_label %]">
                    <img class="header-logo img-fluid"
                        src="[% server:value_logo_source %]"
                        width="140"
                        height="140"
                        fetchpriority="high"
                        decoding="async"
                        alt="[% server:value_teamname_alt_text %]">
                </a>

                <a target="_blank"
                    rel="noopener"
                    href="[% server:value_discordurl_url %]"
                    class="header-status right">
                    <span class="status-icon discord" aria-hidden="true">
                        <svg class="zn-status-mark zn-status-mark-discord" width="40" height="40" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" focusable="false">
                            <path fill="currentColor" d="M19.5 5.34A16.3 16.3 0 0 0 15.44 4l-.5 1.02a15.2 15.2 0 0 0-5.88 0L8.56 4A16.3 16.3 0 0 0 4.5 5.34C1.93 9.18 1.23 12.92 1.58 16.6A16.5 16.5 0 0 0 6.56 19l1.22-1.67a10.7 10.7 0 0 1-1.92-.92l.47-.36c3.7 1.72 7.72 1.72 11.38 0l.46.36c-.6.35-1.24.66-1.91.92L17.48 19a16.5 16.5 0 0 0 4.98-2.4c.42-4.27-.72-7.98-2.96-11.26ZM8.68 14.36c-1.11 0-2.02-1.02-2.02-2.27s.89-2.27 2.02-2.27c1.14 0 2.04 1.03 2.02 2.27 0 1.25-.9 2.27-2.02 2.27Zm6.64 0c-1.11 0-2.02-1.02-2.02-2.27s.89-2.27 2.02-2.27c1.14 0 2.04 1.03 2.02 2.27 0 1.25-.88 2.27-2.02 2.27Z"/>
                        </svg>
                    </span>
                    <span>
                        <span class="status-label">[% text:discord_community %]</span>
                        <strong class="status-title">
                            <span class="discord-status"
                                data-discord-id="[% server:value_discordid_data_discord_id %]" data-discord-unavailable="—">—</span>
                            [% text:member_online_uppercase %]</strong>
                        <span class="status-sub">[% server:value_teamname %]</span>
                    </span><svg class="feather feather-external-link status-discord-link" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" data-ovrix-ready-icon="external-link" focusable="false" aria-hidden="true"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path><polyline points="15 3 21 3 21 9"></polyline><line x1="10" y1="14" x2="21" y2="3"></line></svg>
                </a>
            </div>
        </div>

        <div class="zigzag-group" aria-hidden="true">
            <div class="zigzag-corner zigzag-left"></div>
            <a href="#"
                class="zigzag-center copy-ip"
                data-ip="[% server:value_serverip_primary %]"
                data-copy-message="[% text:ip_address_copied %]"
                data-launcher-title="[% text:launcher_download %]">
                [% text:play_uppercase %]</a>
            <div class="zigzag-corner zigzag-right"></div>
        </div>
    </header>

    <script>
    (function(d,w){
        function install(){
            if(d.__znxCopyIpDelegated)return;
            if(typeof w.initCopyAndStatusWidgets==='function'){
                w.initCopyAndStatusWidgets();
                if(d.__znxCopyIpDelegated)return;
            }
            d.__znxCopyIpDelegated=true;
            d.addEventListener('click',function(e){
                var btn=e.target&&e.target.closest?e.target.closest('.copy-ip'):null;if(!btn)return;
                var ip=btn.getAttribute('data-ip')||'';if(!ip)return;e.preventDefault();
                var launcher=w.ZonelyScript&&typeof w.ZonelyScript.value==='function'&&Number(w.ZonelyScript.value('navigations_scripts_login_form','addons_launcher'))===1;
                if(launcher&&w.Swal&&typeof w.Swal.fire==='function'){
                    w.ZonelyUIComponents.alert({title:btn.getAttribute('data-launcher-title')||'Launcher',html:'<button type="button" id="launcher-download-windows" class="btn btn-success px-4 py-3">WINDOWS</button>',showConfirmButton:false,showCloseButton:true,didOpen:function(p){var x=p.querySelector('#launcher-download-windows');if(x)x.addEventListener('click',function(){w.open('/launcher/windows/download','_blank');});}});return;
                }
                function done(){w.ZonelyUIComponents?.copiedServerAddress(ip,btn.dataset.copyMessage||'IP copied');}
                function legacy(){var input=d.createElement('input');input.value=ip;input.readOnly=true;input.style.cssText='position:fixed;opacity:0;pointer-events:none';d.body.appendChild(input);input.select();var copied=false;try{copied=d.execCommand('copy');}catch(_e){}input.remove();if(copied)done();}
                if(navigator.clipboard&&navigator.clipboard.writeText)navigator.clipboard.writeText(ip).then(done,legacy);else legacy();
            },true);
        }
        if(d.readyState==='loading')d.addEventListener('DOMContentLoaded',function(){w.setTimeout(install,0);},{once:true});else install();
    })(document,window);
    </script>

[% server:end_addons_ingame_equal %]
</div>


<div id="cart-container"></div>

<div id="profilecurrency" class="d-none">
    <select id="currencySwitcher2">

        [% server:prepare_mvcfragmentvars %]
        <option value="[% server:value_currency_cpay_field_value %]"
            [% server:value_cookie_active_currency_cpay %]>
            [% server:value_currency_label %] </option>

    [% server:end_prepare_decpayd_addons_mvcfragmentvars_currentroute %]
</select>
</div>

[% server:discord_header_status %]
