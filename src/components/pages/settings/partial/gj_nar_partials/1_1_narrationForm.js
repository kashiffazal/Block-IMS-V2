import React, { Component } from 'react';
import { Form, Button, message, Modal } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP } from '../../../../services';
import Fade from 'react-reveal/Fade';

class NarrationForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loader: false,
      modalVisible: false,
      viewData: []
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
    values.formName = this.props.data.formName;
    this.setState({ loader: true });
    // console.log(values);
    HTTP('post', '/settingJSON/post/setNarration/', values).then(res => {
      this.setState({ loader: false });
      //console.log(res.data);
    });
    //   }//End if condition
    // });//End form properties
  }//End function

  copyOnClick = (e) => {
    var inp = document.createElement('input');
    document.body.appendChild(inp);
    inp.value = e.target.textContent;
    inp.select();
    document.execCommand('copy', false);
    inp.remove();
    message.config({ duration: 5, maxCount: 3, });
    message.success(e.target.textContent + ' copied.');
  }//End function

  preview = (z) => {
    let e = { ...z };
    let vars = e.vars;
    delete e.vars;
    let vars_vals = e.vars_vals;
    delete e.vars_vals;
    delete e.formName;
    let data = [];
    Object.keys(e).map(i => {
      vars.map((a, k) => {
        e[i] = e[i].split('{{' + a + '}}').join(vars_vals[k]);
        return true
      })
      data.push([z[i], e[i], i]);
      return true
    })
    this.setState({ modalVisible: true, viewData: data });
  }//End function

  render() {
    // const fp = this.formRef.current;
    const data = this.props.data;
    const st = this.state;
    //console.log(data);
    return (
      <React.Fragment>
        <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm}>
          {this.props.loader ?
            <div className="loadingBox">
              <i className='las la-sync-alt la-spin' />
              <div>Loading, Please wait...</div>
            </div>
            :
            <React.Fragment>
              {data ?
                <Fade bottom opposite cascade>
                  <div>
                    <div className="narrationPreviewBtn">
                      <div>Available Variables:</div>
                      <div><button type="button" className="btnToLink" onClick={() => this.preview(data)}><i className="las la-table"></i> View</button></div>
                    </div>
                    <div className="narrationVarBox">
                      {data.vars && data.vars.map(item => {
                        return (
                          <button className="btnToLink" onClick={e => this.copyOnClick(e)} type="button" key={item}>{`{{${item}}}`}</button>
                        )
                      })}
                    </div>
                    {data.formName === 'po' &&
                      <div>
                        <AntInput type="textarea" label="Purchase (Debit)" name="po_purchase" value={data.purchase} />
                        <AntInput type="textarea" label="Seller (Credit)" name="po_seller" value={data.seller} />
                        <AntInput type="textarea" label="Sukri (Credit)" name="po_sukri" value={data.sukri} />
                        <AntInput type="textarea" label="Broker (Credit)" name="po_broker" value={data.broker} />
                      </div>}
                    {data.formName === 'so' &&
                      <div>
                        <AntInput type="textarea" label="Buyer (Debit)" name="so_buyer" value={data.buyer} />
                        <AntInput type="textarea" label="Purchase (Credit)" name="so_purchase" value={data.purchase} />
                        <AntInput type="textarea" label="Sukri (Credit)" name="so_sukri" value={data.sukri} />
                        <AntInput type="textarea" label="Broker (Credit)" name="so_broker" value={data.broker} />
                      </div>}
                    {data.formName === 'py' &&
                      <div>
                        <AntInput type="textarea" label="Debit (Paid To - Cash)" name="py_debit_cash" value={data.debit_cash} />
                        <AntInput type="textarea" label="Credit (Paid From - Cash)" name="py_credit_cash" value={data.credit_cash} />
                        <hr className="m-0 m-t-5 m-b-15" />
                        <AntInput type="textarea" label="Debit (Paid To - Bank)" name="py_debit_bank" value={data.debit_bank} />
                        <AntInput type="textarea" label="Credit (Paid From - Bank)" name="py_credit_bank" value={data.credit_bank} />
                      </div>}
                    {data.formName === 're' &&
                      <div>
                        <AntInput type="textarea" label="Debit (Cash)" name="re_debit_cash" value={data.debit_cash} />
                        <AntInput type="textarea" label="Credit (Cash)" name="re_credit_cash" value={data.credit_cash} />
                        <hr className="m-0 m-t-5 m-b-15" />
                        <AntInput type="textarea" label="Debit (Bank)" name="re_debit_bank" value={data.debit_bank} />
                        <AntInput type="textarea" label="Credit (Bank)" name="re_credit_bank" value={data.credit_bank} />
                        <hr className="m-0 m-t-5 m-b-15" />
                        <AntInput type="textarea" label="Debit (Book Entry)" name="re_debit_book" value={data.debit_book} />
                        <AntInput type="textarea" label="Credit (Book Entry)" name="re_credit_book" value={data.credit_book} />
                      </div>}
                    {data.formName === 'ex' &&
                      <div>
                        <AntInput type="textarea" label="Debit (Paid To - Cash)" name="ex_debit_cash" value={data.debit_cash} />
                        <AntInput type="textarea" label="Credit (Paid From - Cash)" name="ex_credit_cash" value={data.credit_cash} />
                        <hr className="m-0 m-t-5 m-b-15" />
                        <AntInput type="textarea" label="Debit (Paid To - Bank)" name="ex_debit_bank" value={data.debit_bank} />
                        <AntInput type="textarea" label="Credit (Paid From - Bank)" name="ex_credit_bank" value={data.credit_bank} />
                      </div>}
                    {data.formName === 'ch' &&
                      <div>
                        <AntInput type="textarea" label="Debit (Bank)" name="ch_debit_bank" value={data.debit_bank} />
                        <AntInput type="textarea" label="Credit (Bank)" name="ch_credit_bank" value={data.credit_bank} />
                        <hr className="m-0 m-t-5 m-b-15" />
                        <AntInput type="textarea" label="Debit (Book Entry)" name="ch_debit_book" value={data.debit_book} />
                        <AntInput type="textarea" label="Credit (Book Entry)" name="ch_credit_book" value={data.credit_book} />
                      </div>}
                    {data.formName === 'gj' &&
                      <div>
                        <AntInput type="textarea" label="Debit" name="gj_debit" value={data.debit} />
                        <AntInput type="textarea" label="Credit" name="gj_credit" value={data.credit} />
                      </div>}
                    <div className="text-right">
                      <hr className="hr m-b-22" />
                      <Button htmlType="submit" type="primary" loading={st.loader}>Update Narrations</Button>
                    </div>
                  </div>
                </Fade>
                : ''}

              <Modal
                width={800}
                maskClosable={false}
                className="hide-footer"
                centered={true}
                title={"View Narrations"}
                visible={st.modalVisible}
                onOk={() => this.setState({ modalVisible: false })}
                onCancel={() => this.setState({ modalVisible: false })}
                footer={[
                  <Button key={1} onClick={() => this.setState({ modalVisible: false })}>Close</Button>,
                ]}
              >
                {st.viewData.map((item, k) => {
                  return (
                    <div>
                      <b>{item[2].charAt(0).toUpperCase() + item[2].slice(1)}:</b>
                      <div key={k} className="narrationCompare">
                        <div>{item[0]}</div>
                        <div>{item[1]}</div>
                      </div>
                    </div>
                  )
                })}
              </Modal>
            </React.Fragment>
          }


        </Form>
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default NarrationForm;