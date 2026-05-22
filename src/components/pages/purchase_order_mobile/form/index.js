import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';
import { Row, Col, Form, Button, Modal } from 'antd';
import { HTTP, InsertRowInList, GetCurrentDate, setFormStateValues, LoadArrLocalStorage, GetObjectFromArr, GetUserData } from '../../../services';
import ModalAddPurchaseCOA from '../../mutual/modalAddPurchaseCOA';
import { AntInput } from '../../../externalComponents/antd-fields';
import SellerForm from '../../create_accounts_list/forms/seller';
import ScreenLoader from '../../../externalComponents/screen-loader';
import FormRefNumber from '../../mutual/formRefNo';
import MultipleItems from './multiple_Items';
import '../styles.less';


class PurchaseOrderForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      vsm: false,//Visible Add Seller
      getLoader: false,
      postLoader: false,
      formSubmit: false,
      data: {},
      formValues: {},
      multiItemFields: {},
      resetItemImgs: false
    }//End state
  }//End constructor
  formRef = React.createRef();
  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    });
  }//End function


  submitForm = (values) => {
    // e.preventDefault();

    //Wait 0.5 sec to set state on submit btn
    setTimeout(() => {
      if (this.state.formSubmit) {
        this.setState({ formSubmit: false });
        // this.formRef.current.validateFields((err, values) => {
        // if (err) { return false }//End if condition
        this.setState({ postLoader: true });
        values = this.state.formValues;
        //Set image variable to upload
        this.state.multiItemFields.item_img && Object.keys(this.state.multiItemFields.item_img).map(i => {
          if (this.state.multiItemFields.item_img[i]) { values[`item_img${i}`] = this.state.multiItemFields.item_img[i]; }//End if condition
          return true;
        });
        delete this.state.multiItemFields.item_img;
        values.multi_item = JSON.stringify(this.state.multiItemFields);
        //console.log(values);
        //console.log(this.state.multiItemFields);
        HTTP('post', '/purchaseOrderMobile/post/', values).then(res => {
          this.setState({ postLoader: false });
          if (!res) return false;
          this.formRef.current.resetFields();
          if (this.props.match.params.id) {
            this.props.history.push(`/${window.urlpk}/purchaseOrderLogM`);
          } else {
            //console.log(res);
            let new_po_number = res.new_po_number.po_number;
            let formValues = { 'po_number_prifix': new_po_number.split('-')[0], 'po_number': new_po_number, 'po_number_edit_year': new_po_number.split('-')[2], 'po_date': GetCurrentDate('DD-MM-YYYY') }
            this.setState({ formValues: formValues, resetItemImgs: true }, () => {
              this.formRef.current.setFieldsValue({ po_number: res.new_po_number.po_number });
              this.setState({ resetItemImgs: false })
            });
          }//End if condition
        });


        // });
      }//End if condition
    }, 20);//End setTimeout to set form state on submit btn





  }//End function

  updateListData = (newData, listName, fieldName, setOnChangeField = true) => {
    let data = this.state.data;
    data[listName] = InsertRowInList(newData, data[listName]);
    this.setState({ data });
    let fieldObj = {};
    fieldObj[fieldName] = newData.id;
    //console.log(fieldObj);
    this.formRef.current.setFieldsValue(fieldObj);
    setOnChangeField && this.onChangeField(fieldName, newData.id);
  }//End function


  render() {
    const st = this.state;
    const fp = this.formRef.current;
    const fv = this.state.formValues;
    const ocf = this.onChangeField;
    const data = this.state.data;
    //console.log(devPOSetting)
    return (
      <div className="po-form-container">
        <PageTitle
          titleIcon="las la-file-medical"
          titleSpan="Purchase Order"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-down', label: 'Purchase Order' },
            { iconLas: 'las la-file-medical', label: 'Purchase Order Form' }
          ]}
        />
        <div>
          <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">


            <Row gutter={window.rowGutter}>
              <Col lg={19} md={24} sm={24} xs={24}>
                <ScreenLoader active={st.getLoader}>
                  <div className="container">

                    <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
                    <Row gutter={window.rowGutter}>
                      <Col lg={6} md={12}>
                        <FormRefNumber label="PO Number" name="po_number" placeholder="Please type PO Number" value={fv.po_number}
                          data={st.data.po_number}
                          onChange={(e) => this.onChangeField('po_number', e)}
                          onYearChange={(e) => this.onChangeField('po_number_edit_year', e)}
                          disableEdit={st.data.partialReceived}
                          formProps={fp}
                        />
                      </Col>
                      <Col lg={12} md={24}></Col>
                      <Col lg={6} md={12}>
                        <AntInput label="Date" type="datepicker" disabledNextDate name="po_date" placeholder="Please select date" value={fv.po_date} onChange={(e) => this.onChangeField('po_date', e)} />
                      </Col>
                    </Row>
                    <hr className="hr-1 m-t-5 m-b-15" />
                    <MultipleItems data={data} onChange={(e) => this.setState({ multiItemFields: e })} formValues={fv} resetItemImgs={st.resetItemImgs} />
                    <Row gutter={window.rowGutter}>
                      {/* {!acAsOffice &&
                        <Col lg={6} md={6} sm={12} xs={24}>
                          <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vacm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Account</button>
                          <AntInput type="select" label="Account Title" name="ac_ref_id" options={data.contract} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('ac_ref_id', e) }} />
                        </Col>
                      } */}



                      <Col lg={6} md={6} sm={12} xs={24}>
                        <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vsm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Seller</button>
                        <AntInput type="select" label="Seller / Cash" name="seller_ref_id" options={data.seller} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => ocf('seller_ref_id', e)} />
                      </Col>
                      <Col lg={9} md={15} sm={12} xs={24}>
                        <AntInput label="Remarks" name="remarks" onChange={(e) => ocf('remarks', e)} noRequired={true} />
                      </Col>
                      <Col lg={3} md={3} sm={12} xs={24}>
                        <Button className="w-full btn_label_space btn_side_by_side" type="primary" htmlType="submit" onClick={() => this.setState({ formSubmit: true })} loading={st.postLoader}>Submit</Button>
                      </Col>
                    </Row>
                  </div>

                  {/*Add New Account Title (Contract) Modal*/}
                  <ModalAddPurchaseCOA visible={st.vacm} onCancel={() => this.setState({ vacm: false })} addItemData={(e) => this.updateListData(e, 'contract', 'ac_ref_id')} />

                  {/*Add New Seller Modal*/}
                  <Modal
                    className="hide-footer"
                    maskClosable={false}
                    title="Add New Seller"
                    visible={st.vsm}
                    onOk={() => this.setState({ vsm: false })}
                    onCancel={() => this.setState({ vsm: false })}
                    footer={[]}
                  >
                    {st.vsm && <SellerForm responsive={true} closeModal={(e) => this.setState({ vsm: e })} addSellerData={(e) => this.updateListData(e, 'seller', 'seller_ref_id')} />}
                  </Modal>





                </ScreenLoader>
              </Col>
              <Col lg={5} md={24} sm={24} xs={24}>
                <ScreenLoader active={st.getLoader}>
                  {st.getLoader ? <div className="h-210"></div> :
                    <React.Fragment>
                      <div className="container side_details">
                        <p className="heding">Total Quantity:</p>
                        <p className="value">{fv.quantity ? fv.quantity : '-'}</p>
                        <p className="heding">Seller:</p>
                        <p className="value">{fv.seller_ref_id ? GetObjectFromArr(fv.seller_ref_id, 'id', st.data.seller).ac_name : '-'}</p>
                        <p className="heding">Buyer:</p>
                        <p className="value">{fv.buyer_as_company_ref_id ? GetObjectFromArr(fv.buyer_as_company_ref_id, 'id', st.data.buyer_as_company).company_name : '-'}</p>
                      </div>
                    </React.Fragment>
                  }
                </ScreenLoader>
              </Col>
            </Row>

          </Form>
        </div>
      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.setState({ getLoader: true });
    let id = this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '';
    HTTP('get', '/purchaseOrderMobile/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res)
      let formValues = res.formValues;
      if (id && res.formValues) {
        formValues.multi_item = JSON.parse(formValues.multi_item);
        this.setState({ multiItemFields: formValues.multi_item });
        formValues = { ...formValues, 'po_number_prifix': res.formValues.po_number.split('-')[0], 'po_number': res.formValues.po_number, 'po_number_edit_year': res.formValues.po_number.split('-')[2], lotQtyIds: formValues.lotQtyIds, gjId: formValues.gjId, porId: formValues.porId, poAmountId: formValues.poAmountId }
      } else {
        formValues = { 'po_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set PO Number Essentials
        let po_number = res.data.po_number.po_number;
        formValues = {
          ...formValues,
          'po_number_prifix': po_number.split('-')[0],
          'po_number': po_number,
          'po_number_edit_year': po_number.split('-')[2]
        }
      }//End if condition
      this.setState({ data: res.data, formValues: formValues });
      this.formRef.current.setFieldsValue({
        ac_ref_id: formValues.ac_ref_id ? formValues.ac_ref_id : '',
        seller_ref_id: formValues.seller_ref_id ? formValues.seller_ref_id : '',
        remarks: formValues.remarks ? formValues.remarks : ''
      });
      //console.log(res);
    });
  }//End componentDidMount
}//End class

export default PurchaseOrderForm;