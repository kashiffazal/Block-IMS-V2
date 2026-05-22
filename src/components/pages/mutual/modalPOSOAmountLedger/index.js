import React, { Component } from 'react'
import { Modal } from 'antd';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { HTTP, GetUserData } from '../../../services';

class ModalPOSOBalanceLedger extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loader: false,
      data: { ledger: [] },
      isDataLoaded: false,
      refId: null,
      debitCreditOrInOut: '1'
    }//End state
  }//End constructor

  getData = (type, ref_id) => {
    this.setState({ loader: true });
    HTTP('get', '/mutual/get/getPOSOAmountLedger/type/' + type + '/refId/' + ref_id).then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      this.setState({
        isDataLoaded: true,
        refId: ref_id,
        data: res.data,
        debitCreditOrInOut: GetUserData().st.dst.reporting.debitCreditOrInOut
      });
      // console.log(res.data);
    });
  }//End function

  render() {
    const pr = this.props;
    const st = this.state;
    const ledger = st.data.ledgerType === '1' ? true : false;
    const type = st.data.type === 'po' ? true : false;
    const colWidthArr = ledger ? ['10%', '12%', '42%', '12%', '12%', '12%'] : ['10%', '12%', '66%', '0%', '12%', '0%'];
    return (
      <div>
        {pr.children && pr.children}
        <Modal
          title={st.data.title ? st.data.title : 'Loading...'}
          visible={pr.visible}
          centered={true}
          maskClosable={false}
          className="hide-footer coa_module_modal"
          onCancel={() => pr.onClose()}
          width={1024}
        //destroyOnClose={true}
        >
          <ScreenLoader active={st.loader}>
            <div className="gjEntryTable">

              {!st.loader && (st.data.ledger.length === 0) &&
                <div style={{
                  textAlign: 'center',
                  fontSize: '18px',
                  border: '1px dashed #555555',
                  borderRadius: '8px',
                  padding: '22px 10px',
                  background: '#f2f7ff',
                  color: '#000'
                }}>No Transaction</div>}

              {st.data.ledger.length > 0 && <table>
                <thead>
                  <tr>
                    <td style={{ width: colWidthArr[0] }} >Date</td>
                    <td style={{ width: colWidthArr[1], textAlign: 'left' }}>Ref No</td>
                    <td style={{ width: colWidthArr[2], textAlign: 'left' }}>Description</td>
                    {st.debitCreditOrInOut === '1' ?
                      <React.Fragment>
                        {(ledger || type) && <td style={{ width: colWidthArr[type ? 4 : 3] }} className="text-right">{ledger ? 'Debit' : 'Amount'}</td>}
                        {(ledger || !type) && <td style={{ width: colWidthArr[4] }} className="text-right">{ledger ? 'Credit' : 'Amount'}</td>}
                      </React.Fragment>
                      :
                      <React.Fragment>
                        {(ledger || type) && <td style={{ width: colWidthArr[type ? 4 : 3] }} className="text-right">{ledger ? 'Amount In' : 'Amount'}</td>}
                        {(ledger || !type) && <td style={{ width: colWidthArr[4] }} className="text-right">{ledger ? 'Amount Out' : 'Amount'}</td>}
                      </React.Fragment>
                    }
                    {ledger && <td style={{ width: colWidthArr[5] }} className="text-right">Balance</td>}
                  </tr>
                </thead>
                <tbody>
                  {st.data.ledger.map((item, i) => {
                    if (
                      !(type && !ledger && parseInt(item.out) === 0) &&
                      !(!type && !ledger && parseInt(item.in) === 0)
                      ) {
                      return (
                        <tr key={item.key}>
                          <td>{item.tr_date}</td>
                          <td style={{ textAlign: 'left' }}>{item.tr_code}</td>
                          <td style={{ textAlign: 'left' }}>{item.description}</td>
                          {st.debitCreditOrInOut === '1' ?
                            <React.Fragment>
                              {(ledger || type) && <td className="text-right">{ledger ? item.debit : item.out}</td>}
                              {(ledger || !type) && <td className="text-right">{ledger ? item.credit : item.in}</td>}
                            </React.Fragment>
                            :
                            <React.Fragment>
                              {(ledger || type) && <td className="text-right">{ledger? item.in : item.out}</td>}
                              {(ledger || !type) && <td className="text-right">{ledger ? item.out : item.in}</td>}
                            </React.Fragment>
                          }
                          {ledger && <td className="text-right">{item.balance}</td>}
                        </tr>
                      )//End return
                    } else { return false }//End if condition
                  })}

                  {ledger &&
                    <tr className="total-row">
                      <td colSpan="3">Total</td>
                      <td className="text-right"><strong>{st.data.totalDebit}</strong></td>
                      <td className="text-right"><strong>{st.data.totalCredit}</strong></td>
                      <td className="text-right"><strong>{st.data.balance}</strong></td>
                    </tr>
                  }

                </tbody>
              </table>}
            </div>
            {st.loader && <div className="h-170" />}
          </ScreenLoader>
        </Modal>
      </div>
    )//End return
  }//End render

  // componentDidMount() {
  //   this.getData(this.props.type, this.props.soRefId);
  // }//End componentDidMount

  componentDidUpdate(prevProps) {
    if ((prevProps.visible !== this.props.visible) && (this.props.visible !== false) && ((!this.state.isDataLoaded) || (this.state.refId !== this.props.soRefId))) {
      this.getData(this.props.type, this.props.soRefId);
    }//End if condition
  }//End componentDidMount


}//End class
export default ModalPOSOBalanceLedger;