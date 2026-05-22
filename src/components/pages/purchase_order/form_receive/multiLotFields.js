import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import MFS from '../../../services/multiple_field_services';
import ModalAddLotNumber from '../../mutual/modalAddLotNumber';
import { arraySum } from '../../../services';


class MultipleLotFields extends Component {
  constructor(props) {
    super(props);
  this.state = {
    rowArr: [1],
    fieldValues: {},
    visibleAddLotModal: false,
    lotIndex: 0,
    quantity: [],
    newLotList: []
  }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
      //console.log(this.state.fieldValues);
    });
  }//End function

  setFieldsOnLoad = () => {
    if (this.props.loadData) {
      let data = this.props.loadData;
      //console.log(data);
      // let data = {
      //   lot_ref_id: { 1: '11', 2: '10' },
      //   quantity: { 1: '27454', 2: '7454' }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      //console.log(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        this.props.formProps.setFieldsValue(set.formValObj);
        this.SelectOneItemOneTime();
        this.props.onChange(data);
        //Get totalQuantity ----------------------------//
        let totalQuantity = [];
        set.rowArr.forEach((item, i) => { totalQuantity[i] = data.quantity[Object.keys(data.quantity)[i]]; })
        this.setState({ quantity: totalQuantity });
        this.props.totalQty(arraySum(totalQuantity))
        //----------------------------------------------//
        // });
      });
    }//End if condition
  }//End if condition

  setQuantity = (e, index) => {
    let quantity = [...this.state.quantity];
    quantity[index] = e;
    this.setState({ quantity }, () => { this.props.totalQty(arraySum(quantity)) });
  }//End function

  //Make Select ont Lot number at one time
  SelectOneItemOneTime = () => {
    setTimeout(() => {
      this.setState({
        newLotList: MFS.SelectOneItemOneTime(
          this.state.rowArr,
          this.props.lotNumberList,
          this.props.formProps,
          'lot_ref_id'
        )
      });
    }, 100)
  }//End function

  render() {
    // const fp = this.props.formProps;
    const fv = this.state.fieldValues;
    const rowArr = this.state.rowArr;
    const lotNumberList = this.props.lotNumberList;
    const godownList = this.props.godownList;
    const selectedGodown = this.props.selectedGodown;
    const getLotListLoader = this.props.getLotListLoader;
    const newLotList = this.state.newLotList;
    return (
      <React.Fragment>
        {rowArr.map((item, index) => {
          return (
            <React.Fragment key={index}>
              <Row gutter={window.rowGutter}>
                <Col lg={8} md={8} sm={24} xs={24}>
                  <button type="button" className="field-side-label-btn" onClick={() => this.setState({ visibleAddLotModal: true, lotIndex: item })}><i className="las la-plus-circle add_new_icon" /> Add New</button>
                  <AntInput type="select" label="Lot Number" name={`lot_ref_id%${item}`}  options={newLotList[item] ? newLotList[item] : lotNumberList} setValueLabel={['id', 'lot_number']} filter={true} loading={getLotListLoader}
                    onChange={(e) => {
                      this.onChangeVal(`lot_ref_id%${item}`, e);
                      this.SelectOneItemOneTime();
                    }}
                  />
                </Col>
                <Col lg={8} md={8} sm={24} xs={24}>
                  {this.props.visibleOnAccountLink &&
                    ((arraySum(this.state.quantity) > 0) && index === 0) && <button type="button" className="field-side-label-btn" onClick={() => this.props.viewOnAccDetails()}><i className="las la-th-large add_new_icon" /> O/A Details</button>
                  }
                  <AntInput type="number" label="Quantity" name={`quantity%${item}`} step={0} className="hide-arrow number-text-right" 
                    onChange={(e) => {
                      this.onChangeVal(`quantity%${item}`, e);
                      this.setQuantity(e, index);
                    }}
                  />
                </Col>
                <Col lg={8} md={8} sm={24} xs={24}>
                  <Row gutter={10} className="m-b-15">
                    <Col lg={12} md={12} sm={12} xs={12}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.addDisabled(rowArr, index)}
                        onClick={() => {
                          this.setState({ rowArr: MFS.addRow(rowArr) }, () => {
                            this.SelectOneItemOneTime();
                          });
                        }}>Add <i className="las la-plus-circle m-l-3" /></Button>
                    </Col>
                    <Col lg={12} md={12} sm={12} xs={12}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.lessDisabled(rowArr)}
                        onClick={() => {
                          let rr = MFS.removeRow(rowArr, index, fv, item);
                          this.setQuantity(0, index);
                          this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                        }}>Less <i className="las la-minus-circle m-l-3" /></Button>
                    </Col>
                  </Row>
                </Col>
              </Row>
            </React.Fragment>
          )
        })}
        <ModalAddLotNumber
          visible={this.state.visibleAddLotModal}
          onCancel={() => this.setState({ visibleAddLotModal: false })}
          godownList={godownList}
          selectedGodown={selectedGodown}
          addDatainLotList={e => {
            this.props.updateList(e, 'lotNumber', 'lot_ref_id%' + this.state.lotIndex);
            this.onChangeVal('lot_ref_id%' + this.state.lotIndex, e.id);
          }}
        />
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    // console.log(prevProps.loadData,' !== ',this.props.loadData);
    // if ((prevProps.loadData !== this.props.loadData)) {
    //   this.setFieldsOnLoad();
    //   console.log('ddddddddddd');
    // }//End if condition
    if ((prevProps.lotNumberList !== this.props.lotNumberList)) {
      this.setState({ newLotList: [] }, () => {
        MFS.ResetFieldsByFieldName(this.state.rowArr, 'lot_ref_id', this.props.formProps);
      });
    }//End if condition
  }//End componentDidMount

}//End Class
export default MultipleLotFields;