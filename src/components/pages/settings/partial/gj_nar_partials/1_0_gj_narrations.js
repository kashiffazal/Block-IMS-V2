import React, { Component } from 'react';
import { HTTP } from '../../../../services';

class GJNarrations extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loader: {},
      selectedForm: null
    }//End state
  }//End constructor
  getNarrationSetting = (formName) => {
    let loader = this.state.loader;
    loader[formName] = true;
    this.props.globalLoader(true);
    this.props.data(null);
    this.setState({ loader: loader, selectedForm: formName });
    HTTP('get', '/settingJSON/get/getNarration/formName/' + formName).then(res => {
      this.props.globalLoader(false);
      loader[formName] = false;
      this.setState({ loader: loader });
      this.props.data({ ...res.data, formName: formName });
    });
  }//End function
  render() {
    const st = this.state;
    return (
      <React.Fragment>
        <button disabled={st.loader.po || st.selectedForm === 'po'} className={`btnToLink narrationBox ${st.selectedForm === 'po' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('po')}>
          <span><i className="las la-arrow-alt-circle-down" /> PO - Purchase Order</span> <i className={`las ${st.loader.po ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
        <button disabled={st.loader.so || st.selectedForm === 'so'} className={`btnToLink narrationBox ${st.selectedForm === 'so' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('so')}>
          <span><i className="las la-arrow-alt-circle-up" /> SO - Sale Order</span> <i className={`las ${st.loader.so ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
        <button disabled={st.loader.py || st.selectedForm === 'py'} className={`btnToLink narrationBox ${st.selectedForm === 'py' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('py')}>
          <span><i className="las la-money-bill" /> PY - Payment Voucher</span> <i className={`las ${st.loader.py ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
        <button disabled={st.loader.re || st.selectedForm === 're'} className={`btnToLink narrationBox ${st.selectedForm === 're' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('re')}>
          <span><i className="las la-money-bill-alt" /> RE - Receipt Voucher</span> <i className={`las ${st.loader.re ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
        <button disabled={st.loader.ex || st.selectedForm === 'ex'} className={`btnToLink narrationBox ${st.selectedForm === 'ex' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('ex')}>
          <span><i className="las la-wallet" /> EX - Expense Voucher</span> <i className={`las ${st.loader.re ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
        <button disabled={st.loader.ch || st.selectedForm === 'ch'} className={`btnToLink narrationBox ${st.selectedForm === 'ch' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('ch')}>
          <span><i className="las la-book" /> CH - Cheque Book</span> <i className={`las ${st.loader.ch ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
        <button disabled={st.loader.gj || st.selectedForm === 'gj'} className={`btnToLink narrationBox ${st.selectedForm === 'gj' && 'narrationBoxActive'}`} type="button" onClick={() => this.getNarrationSetting('gj')}>
          <span><i className="las la-book-open" /> GJ - General Journal</span> <i className={`las ${st.loader.gj ? 'la-sync-alt la-spin' : 'la-angle-double-right'}`} />
        </button>
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default GJNarrations;