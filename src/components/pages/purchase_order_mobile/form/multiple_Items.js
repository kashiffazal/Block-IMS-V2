import React, { Component } from 'react';
import { Row, Col, Button, Modal } from 'antd';
import { HTTP, InsertRowInList } from '../../../services';
import { AntInput } from '../../../externalComponents/antd-fields';
import UploadImage from '../../../externalComponents/andt-upload-and-crop-image-component'
import ItemForm from '../../create_accounts_list/forms/item';
import VarietyForm from '../../create_accounts_list/forms/variety';
import ModelForm from '../../create_accounts_list/forms/model';
import BrandForm from '../../create_accounts_list/forms/brand';
import MFS from '../../../services/multiple_field_services';
// import BrokerForm from '../../../create_accounts_list/forms/broker';

class MultipleItems extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1],
      fieldValues: {},
      viewAddNewBrokerModal: false,//Visible Add Broker modal
      updatableBrokerFieldName: '',
      selectedRow: '1',
      vaim: false,//Visible Add Item Modal
      vavm: false,//Visible Add Variety Modal
      vamm: false,//Visible Add Variety Modal
      vbm: false,//Visible Add Brand modal
      data: {},
      vd: {},
      md: {},
      gval: {}, //Get Variety Loader
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
      //console.log(this.state.fieldValues)
    });
  }//End function

  setMultiList = () => {
    let list = this.props.data;
    // console.log(list);
    if (list.item) {
      let rowArr = this.state.rowArr;
      let data = {};
      rowArr.map(i => { data[i] = list; return true; })
      this.setState({ data: data });
      // console.log(data);
    }//End if condition
  }//End function

  lessMultiList = (index) => {
    let vd = this.state.vd;
    let md = this.state.md;
    let data = this.state.data;
    delete vd[index];
    delete md[index];
    delete data[index];
    this.setState({ data: data, vd: vd, md: md });
  }//End function


  setFieldsOnLoad = () => {
    if (this.props.formValues.multi_item) {
      let data = this.props.formValues.multi_item;
      //console.log(data);
      // let data = {
      //   broker_ref_id: { 1: '11', 2: '10' },
      //   brokery_type_ref_id: { 1: '2', 2: '4' },
      //   brokery: { 1: 0.5, 2: 2500 }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        this.props.fp.setFieldsValue(set.formValObj);
        this.setMultiList();
        this.setState({ vd: this.props.formValues.variety_list, md: this.props.formValues.model_list })
      })
    } else {
      this.setMultiList();
    }//End if condition
  }//End if condition

  getVarietyAndModelByItem = (index, id, skipReset = false) => {
    if (!id) { return false };
    let gval = {};
    gval[index] = true;
    this.setState({ gval: gval });
    HTTP('get', '/purchaseOrderMobile/get/getVarietyAndModelByItem/' + id).then(res => {
      gval[index] = false;
      this.setState({ gval: false });
      if (!res) return false;
      let variety = {};
      variety[index] = res.data.variety;
      let model = {};
      model[index] = res.data.model;
      this.setState({ vd: { ...this.state.vd, ...variety }, md: { ...this.state.md, ...model } });
      let formObj = {};
      formObj[`variety_ref_id%${index}`] = '';
      formObj[`model_ref_id%${index}`] = '';
      this.props.fp.setFieldsValue(formObj)
      //console.log(res)
    });
  }//End function

  updateVarietyAndModel = (newData, keyword) => {
    let index = this.state.selectedRow;
    let data = keyword === 'variety' ? this.state.vd[index] : this.state.md[index];
    let dataList = data ? data : [];
    dataList = InsertRowInList(newData, dataList);

    let dataObj = {};
    dataObj[index] = dataList;
    dataList = dataObj;

    let formObj = {};

    if (keyword === 'variety') {
      this.setState({ vd: { ...this.state.vd, ...dataList } });
      formObj[`variety_ref_id%${index}`] = newData.id;
      this.props.fp.setFieldsValue(formObj);
      this.onChangeVal(`variety_ref_id%${index}`, newData.id);
    }
    if (keyword === 'model') {
      this.setState({ md: { ...this.state.md, ...dataList } });
      formObj[`model_ref_id%${index}`] = newData.id;
      this.props.fp.setFieldsValue(formObj);
      this.onChangeVal(`model_ref_id%${index}`, newData.id);
    }//End function
  }//End function

  updateListData = (newData, listName, fieldName) => {
    let index = this.state.selectedRow;
    let data = this.props.data;
    data[listName] = InsertRowInList(newData, data[listName]);

    //console.log(data);

    //data[index][listName] = InsertRowInList(newData, data[listName]);
    // this.setState({ data });
    this.setFieldsOnLoad();
    let fieldObj = {};
    fieldObj[`${fieldName}${index}`] = newData.id;
    //console.log(fieldObj);
    this.props.fp.setFieldsValue(fieldObj);
    this.onChangeVal(`${fieldName}%${index}`, newData.id);
  }//End function

  render() {
    const data = this.state.data;
    const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    const st = this.state;
    const ocf = this.onChangeVal;
    const resetItemImgs = this.props.resetItemImgs;
    return (
      <React.Fragment>
        {rowArr.map((item, index) => {
          return (
            <Row gutter={window.rowGutter} key={index} className={st.rowArr.length > 1 ? 'item-container' : ''}>
              <Col lg={6} md={12} sm={24} xs={24}>
                {!resetItemImgs &&
                  <UploadImage
                    title="Upload Item Image"
                    inputFile={true}
                    onChange={(e) => ocf(`item_img%${item}`, e)}
                    imageMaxSize={100000000}
                    acceptedFileTypes='image/x-png, image/png, image/jpg, image/jpeg, image/gif'
                    loadImage={{
                      path: "",
                      image: (
                        (fv.item_ref_id && fv.item_ref_id[item]) &&
                        (fv.model_ref_id && fv.model_ref_id[item]) &&
                        (fv.variety_ref_id && fv.variety_ref_id[item]) &&
                        (fv.brand_ref_id && fv.brand_ref_id[item])
                      ) ? `${window.domainPath}/files/uploads/items/${fv.item_ref_id[item]}-${fv.model_ref_id[item]}-${fv.variety_ref_id[item]}-${fv.brand_ref_id[item]}.jpg` :
                        require('../../../externalComponents/andt-upload-and-crop-image-component/no-preview-item.jpg')
                    }}
                    width="218px"
                    height="204px"
                    previewWidthHeightAsSame={true}
                    aspectRatio={[1.1, 1]}
                  />
                }
              </Col>
              <Col lg={18} md={12} sm={24} xs={24}>
                <Row gutter={window.rowGutter} >
                  <Col lg={8} md={12} sm={24} xs={24}>
                    <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vaim: true, selectedRow: item })}><i className="las la-plus-circle add_new_icon"></i> Add New Item</button>
                    <AntInput type="select" label="Item" name={"item_ref_id%" + item} options={data[item] && data[item].item} setValueLabel={['id', 'item_name']} filter={true} onChange={(e) => { this.getVarietyAndModelByItem(item, e, false); ocf(`item_ref_id%${item}`, e) }} />
                  </Col>
                  <Col lg={8} md={12} sm={24} xs={24}>
                    {fp && fp.getFieldValue(`item_ref_id%${item}`) && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vamm: true, selectedRow: item })}><i className="las la-plus-circle add_new_icon"></i> Add New Model</button>}
                    <AntInput type="select" label="Model" name={"model_ref_id%" + item} options={st.md[item] && st.md[item]} setValueLabel={['id', 'model_title']} filter={true} loading={st.gval[item] || st.gil} onChange={(e) => ocf(`model_ref_id%${item}`, e)} disabled={st.dvf || !fv.item_ref_id} />
                  </Col>
                  <Col lg={8} md={12} sm={24} xs={24}>
                    {fp && fp.getFieldValue(`item_ref_id%${item}`) && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vavm: true, selectedRow: item })}><i className="las la-plus-circle add_new_icon"></i> Add New Variety</button>}
                    <AntInput type="select" label="Variety" name={"variety_ref_id%" + item} options={st.vd[item] && st.vd[item]} setValueLabel={['id', 'variety_title']} filter={true} loading={st.gval[item] || st.gil} onChange={(e) => ocf(`variety_ref_id%${item}`, e)} disabled={st.dvf || !fv.item_ref_id} />
                  </Col>
                  <Col lg={8} md={3} sm={12} xs={24}>
                    <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vbm: true, selectedRow: item })}><i className="las la-plus-circle add_new_icon"></i> Add New Brand</button>
                    <AntInput type="select" label="Brand" name={"brand_ref_id%" + item} options={data[item] && data[item].brand} setValueLabel={['id', 'brand']} filter={true} loading={st.gil} onChange={(e) => ocf(`brand_ref_id%${item}`, e)} disabled={st.dof} />
                  </Col>
                  <Col lg={8} md={3} sm={12} xs={24}>
                    <AntInput type="number" step={0} className="hide-arrow" label="Purchase Price" name={"purchase_price%" + item} onChange={(e) => ocf(`purchase_price%${item}`, e)} />
                  </Col>
                  <Col lg={8} md={3} sm={12} xs={24}>
                    <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Quantity" name={"quantity%" + item} placeholder="e.g. 230" onChange={(e) => ocf(`quantity%${item}`, e)} />
                  </Col>
                  <Col lg={12} md={3} sm={12} xs={24}>
                    <AntInput label="Item Description" name={"item_desc%" + item} onChange={(e) => ocf(`item_desc%${item}`, e)} noRequired={true} />
                  </Col>
                  <Col lg={4} md={3} sm={12} xs={24}>
                    <Button className="w-full btn_label_space btn_side_by_side" type="dashed">Add IMEI<i className="las la-plus-circle m-l-3" /></Button>
                  </Col>
                  <Col lg={4} md={12} sm={12} xs={12}>
                    <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                      onClick={() => { this.setState({ rowArr: MFS.addRow(rowArr) }, () => { this.setMultiList() }); }}
                      disabled={MFS.addDisabled(rowArr, index)}
                    >Add <i className="las la-plus-circle m-l-3" /></Button>
                  </Col>
                  <Col lg={4} md={12} sm={12} xs={12}>
                    <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                      disabled={MFS.lessDisabled(rowArr)}
                      onClick={() => {
                        let rr = MFS.removeRow(rowArr, index, fv, item);
                        this.setState({ rowArr: rr[0], fieldValues: rr[1] });
                        this.lessMultiList(item);
                      }}>Less <i className="las la-minus-circle m-l-3" /></Button>
                  </Col>
                </Row>

              </Col>
            </Row>
          )
        })}
        {/*Add New Item Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Item"
          visible={st.vaim}
          onOk={() => this.setState({ vaim: false })}
          onCancel={() => this.setState({ vaim: false })}
          footer={[]}
        >
          <ItemForm responsive={true} closeModal={(e) => this.setState({ vaim: e })} addItemData={(e) => this.updateListData(e, 'item', 'item_ref_id')} />
        </Modal>

        {/*Add New Model Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Model"
          visible={st.vamm}
          onOk={() => this.setState({ vamm: false })}
          onCancel={() => this.setState({ vamm: false })}
          footer={[]}
        >
          {st.vamm && <ModelForm responsive={true} itemValueFixed={fp && fp.getFieldValue(`item_ref_id%${this.state.selectedRow}`) && fp.getFieldValue(`item_ref_id%${this.state.selectedRow}`)} closeModal={(e) => this.setState({ vamm: e })} addModelData={(e) => this.updateVarietyAndModel(e, 'model')} />}
        </Modal>

        {/*Add New Variety Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Variety"
          visible={st.vavm}
          onOk={() => this.setState({ vavm: false })}
          onCancel={() => this.setState({ vavm: false })}
          footer={[]}
        >
          {st.vavm && <VarietyForm responsive={true} itemValueFixed={fp && fp.getFieldValue(`item_ref_id%${this.state.selectedRow}`) && fp.getFieldValue(`item_ref_id%${this.state.selectedRow}`)} closeModal={(e) => this.setState({ vavm: e })} addVarietyData={(e) => this.updateVarietyAndModel(e, 'variety')} />}
        </Modal>


        {/*Add New Brand Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Brand"
          visible={st.vbm}
          onOk={() => this.setState({ vbm: false })}
          onCancel={() => this.setState({ vbm: false })}
          footer={[]}
        >
          {st.vbm && <BrandForm responsive={true} closeModal={(e) => this.setState({ vbm: e })} addBrandData={(e) => this.updateListData(e, 'brand', 'brand_ref_id')} />}
        </Modal>

      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) { this.setFieldsOnLoad() }//End if condition
    if ((prevProps.resetItemImgs !== this.props.resetItemImgs)) { this.setState({ fieldValues: {} }) }//End if condition
  }//End componentDidMount


}//End Class
export default MultipleItems;