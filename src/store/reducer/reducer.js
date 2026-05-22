const INITIAL_STATE = {
  showLoginScreen: false,
  app_data: {
    app_name: 'Block IMS',
    app_title: 'Block IMS - Innotech Cloud',
    logo_h: 'product-logopsd-h.png',
    logo_h_w: 'product-logopsd-h-w.png',
    logo_v: 'product-logopsd-v.png',
    logo_v_w: 'product-logopsd-v-w.png',
    blockHTML: '<h1>Blocked</h1>',
    blockStatus: false,
    maintenanceHTML: '<h1>Maintenance</h1>',
    maintenanceStatus: false,
    version: '1.0',
   // appType: 'mobile',
    appClients: 'zeeshanEntp',
    // appClients: 'theGadgeFactory',
  },
  developedByRouteName: 'developedBy',
  company_data: {
    zeeshanEntp: {
      name: 'Zeeshan Enterprises',
      webLink: 'http://www.zeeshanenterprises.pk/',
      webDomain: 'www.zeeshanenterprises.pk',
      logo: 'logo.png',
      loginScreenType : 1,
    },
    theGadgeFactory: {
      name: 'theGadgeFactory',
      webLink: '',
      webDomain: '',
      logo: 'theGadgeFactory-logo.png',
      loginScreenType : 2,
    }
  },
  brand: {
    name: 'Innotech Cloud',
    url: 'https://www.innotechcloud.com/',
    url_contact_us: 'https://www.innotechcloud.com/contact-us',
    url_about_us: 'https://www.innotechcloud.com/about-us',
    logo: 'brand-logo.png',
    logo_w: 'brand-logo-w.png',
    icon: 'brand-ico.png',
    dev_name: 'Kashif Fazal',
    dev_url: 'https://www.innotechcloud.com/kashiffazal'
  },

  /*Other app values*/
  ud: {},
  sideNavMenu: null,
  notify_ticket_list: {},
  notify_ticket_count: '',
}

const Data = (states = INITIAL_STATE, action) => {
  var res = { ...states };
  res[action.type] = action.payload;
  return (res ? res : states);
}

export default Data;

