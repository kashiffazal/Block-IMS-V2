import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import MFS from '../../../services/multiple_field_services';
import { HTTP,SetDatePicker } from '../../../services';

class ItemMultiFields extends Component {
	constructor(props) {
		super(props);
		this.state = {
			rowArr: [1],
			fieldValues: {},
			varietyGetLoader: {},
			varietyList: {},
			lotGetLoader: {},
			lotList: {}
		}//End state
	}//End constructor

	onChangeVal = (fieldName, fieldValue) => {
		this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
			this.props.onChange(this.state.fieldValues);
		});
	}//End function

	setFieldsOnLoad = () => {
		// console.log(this.props.formValues.item_details);return false;
		if (this.props.formValues.item_details) {
			let data = this.props.formValues.item_details;
			// console.log(data);
			data['op_stock_date'] && Object.keys(data['op_stock_date']).forEach(item => {
        data['op_stock_date'][item] = SetDatePicker(data['op_stock_date'][item]);
				// this.getLot(data['godown_ref_id'][item],item);
      });

			// data['item_ref_id'] && Object.keys(data['item_ref_id']).forEach(item => {
			// 	this.getVariety(data['item_ref_id'][item],item);
      // });
			this.setState({varietyList : this.props.formValues.varietyData, lotList : this.props.formValues.lotData});
			// let data = {
			//   broker_ref_id: { 1: '11', 2: '10' },
			//   brokery_type_ref_id: { 1: '2', 2: '4' },
			//   brokery: { 1: 0.5, 2: 2500 }
			// }
			// this.setState({ fieldValues: data });
			// let set = MFS.loadDataOnMount(data);
			let set = MFS.loadDataOnMount(data);
			this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
				this.props.fp.setFieldsValue(set.formValObj)
			})
		}//End if condition
	}//End if condition

	getVariety = (itemRefId, index) => {
		let varietyList = this.state.varietyList;
		//@ Rest Variety Field
		let varField = {};
		varField[`variety_ref_id%${index}`] = '';
		this.props.fp.setFieldsValue(varField);
		if (!itemRefId) { return false; }
		//@ If variety is already taken of item then use them, don't get again the same data
		if (!varietyList[itemRefId]) {
			let varietyGetLoader = this.state.varietyGetLoader;
			varietyGetLoader[index] = true;
			this.setState({ varietyGetLoader });
			HTTP('get', '/chartOfAccount/get/get_variety_by_item/' + itemRefId).then(res => {
				varietyGetLoader[index] = false;
				this.setState({ varietyGetLoader });
				if (!res) { return false; }
				varietyList[itemRefId] = res.data;
				// console.log(varietyList);
				this.setState({ varietyList }, () => {
					//@ If this is just single value then auto select variety
					this.autoSelectValueFromListOnSingleValue(res.data, `variety_ref_id%${index}`);
				});
			});
		} else {
			//@ If this is just single value then auto select variety
			this.autoSelectValueFromListOnSingleValue(varietyList[itemRefId], `variety_ref_id%${index}`);
		}//End if condition
	}//End function

	getLot = (godownRefId, index) => {
		let lotList = this.state.lotList;
		//@ Rest Lot Field
		let lotField = {};
		lotField[`lot_ref_id%${index}`] = '';
		this.props.fp.setFieldsValue(lotField);
		if (!godownRefId) { return false; }
		//@ If lot is already taken of godown then use them, don't get again the same data
		if (!lotList[godownRefId]) {
			let lotGetLoader = this.state.lotGetLoader;
			lotGetLoader[index] = true;
			this.setState({ lotGetLoader });
			HTTP('get', '/chartOfAccount/get/get_lot_by_godown/' + godownRefId).then(res => {
				lotGetLoader[index] = false;
				this.setState({ lotGetLoader });
				if (!res) { return false; }
				lotList[godownRefId] = res.data;
				this.setState({ lotList }, () => {
					//@ If this is just single value then auto select variety
					this.autoSelectValueFromListOnSingleValue(res.data, `lot_ref_id%${index}`);
				});
			});
		} else {
			//@ If this is just single value then auto select variety
			this.autoSelectValueFromListOnSingleValue(lotList[godownRefId], `lot_ref_id%${index}`);
		}//End if condition
	}//End function

	autoSelectValueFromListOnSingleValue = (data, fieldName) => {
		if (data.length === 1) {
			let varField = {};
			varField[fieldName] = data[0].value;
			this.props.fp.setFieldsValue(varField);
			this.onChangeVal(fieldName, data[0].value)
		}//End if condition
	}//End function


	render() {
		const data = this.props.data;
		const fp = this.props.fp;
		const rowArr = this.state.rowArr;
		const fv = this.state.fieldValues;
		const st = this.state;
		return (
			rowArr.map((item, index) => {
				return (
					<div className="item-container" key={index} >
						<div className="item-container-row">
							<h3 className="heading">Attached Item with Purchase Account</h3>
							<Row gutter={10}>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="select" label="Item" name={`item_ref_id%${item}`} options={data.itemList} filter={true}
										onChange={(e) => {
											this.onChangeVal(`item_ref_id%${item}`, e);
											this.getVariety(e, item);
										}}
									// noRequired={true}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="select" label="Variety" name={`variety_ref_id%${item}`}
										options={st.varietyList[fp && fp.getFieldValue(`item_ref_id%${item}`)]} filter={true}
										onChange={(e) => this.onChangeVal(`variety_ref_id%${item}`, e)}
										placeholder="asdf"
										// noRequired={fp && !fp.getFieldValue(`item_ref_id%${item}`)}
										loading={st.varietyGetLoader[item]}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="select" label="Origin" name={`origin_ref_id%${item}`}
										options={data.originList} filter={true}
										onChange={(e) => this.onChangeVal(`origin_ref_id%${item}`, e)}
									// noRequired={fp && !fp.getFieldValue(`item_ref_id%${item}`)}
									/>
								</Col>
								{/* <Col lg={8} md={12} sm={24} xs={24}>
									<div className="opStockLabel">Opening Stock</div>
								</Col> */}
								<Col lg={24} md={24} sm={24} xs={24}>
									<div className="opStockLabelLine">Purchase Account Opening Stock</div>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="select" label="Stock for Company" name={`company_ref_id%${item}`}
										options={data.companyListWithBranches} filter={true}
										onChange={(e) => this.onChangeVal(`company_ref_id%${item}`, e)}
										noRequired={fp && !fp.getFieldValue(`op_stock_qty%${item}`)}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="select" label="Stock In Godown" name={`godown_ref_id%${item}`} options={data.godownList} filter={true}
										onChange={(e) => {
											this.onChangeVal(`godown_ref_id%${item}`, e);
											this.getLot(e, item);
										}}
										noRequired={fp && !fp.getFieldValue(`op_stock_qty%${item}`)}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="select" label="Lot Number" name={`lot_ref_id%${item}`}
										options={st.lotList[fp.getFieldValue(`godown_ref_id%${item}`)]} filter={true}
										onChange={(e) => this.onChangeVal(`lot_ref_id%${item}`, e)}
										noRequired={fp && !fp.getFieldValue(`op_stock_qty%${item}`)}
										loading={st.lotGetLoader[item]}
									/>
								</Col>
								<Col lg={24} md={24} sm={24} xs={24}>
									<AntInput type="select" label="On Account (Buyer)" name={`on_account_ref_id%${item}`}
										options={data.onAccountBuyers} filter={true}
										onChange={(e) => this.onChangeVal(`on_account_ref_id%${item}`, e)}
										noRequired={fp && !fp.getFieldValue(`op_stock_qty%${item}`)}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="datepicker" disabledNextDate label="Stock Date (Optional)" name={`op_stock_date%${item}`}
										onChange={(e) => this.onChangeVal(`op_stock_date%${item}`, e)}
										noRequired={fp && !fp.getFieldValue(`op_stock_qty%${item}`)}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<AntInput type="number" label="Stock Quantity" step={0} name={`op_stock_qty%${item}`} className="hide-arrow number-text-right"
										onChange={(e) => this.onChangeVal(`op_stock_qty%${item}`, e)}
										noRequired={fp && !fp.getFieldValue(`op_stock_date%${item}`)}
									/>
								</Col>
								<Col lg={8} md={12} sm={24} xs={24}>
									<Row gutter={10} className="m-b-15">
										<Col lg={12} md={12} sm={12} xs={12}>
											<Button className="w-full btn_label_space btn_side_by_side" type="primary"
												onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}
												disabled={MFS.addDisabled(rowArr, index) || data.partialReceived}
											>Add <i className="las la-plus-circle m-l-3" /></Button>
										</Col>
										<Col lg={12} md={12} sm={12} xs={12}>
											<Button className="w-full btn_label_space btn_side_by_side" type="dashed"
												disabled={MFS.lessDisabled(rowArr) || data.partialReceived}
												onClick={() => {
													let rr = MFS.removeRow(rowArr, index, fv, item);
													this.setState({ rowArr: rr[0], fieldValues: rr[1] })
												}}>Less <i className="las la-minus-circle m-l-3" /></Button>
										</Col>
									</Row>
								</Col>
							</Row>
						</div>
					</div>
				)
			})
		);//End return
	}//End render

	componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
	componentDidUpdate(prevProps) {
		if ((prevProps.data !== this.props.data)) { this.setFieldsOnLoad() }//End if condition
	}//End componentDidMount


}//End Class
export default ItemMultiFields;