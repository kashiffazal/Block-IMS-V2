import React, { Component } from 'react';
import { Row, Col } from 'antd';
import { AntInput } from '../../../../../externalComponents/antd-fields';

class FieldsWithoutMulti extends Component {
  render() {
    const pr = this.props;
    const st = pr.st;
    const refBy_ref_id = pr.refBy_ref_id;
    const allowRef = pr.allowRef;
    const devEXSetting = pr.devEXSetting;
    const multiRemarks = devEXSetting.allowMultiRemarksWithExpSelect;
    const data = pr.data;
    const ocf = pr.ocf;
    const fp = pr.fp;
    return (
      <Row gutter={window.rowGutter}>
        <Col lg={refBy_ref_id ? 8 : (allowRef ? 16 : 8)} md={refBy_ref_id ? 8 : (allowRef ? 16 : 8)} sm={allowRef ? 12 : 24} xs={24}>
          <AntInput type="select" label="Paid To" name="paid_to_ref_id" options={data.paid_to_list} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('paid_to_ref_id', e); }} />
        </Col>
        {((st.refWereExists || refBy_ref_id) || allowRef) &&
          <Col lg={8} md={8} sm={12} xs={24}>
            <AntInput type="select" label="Ref By" name="refBy_ref_id" options={data.ref_list} setValueLabel={['id', 'name']} filter={true} onChange={(e) => { ocf('refBy_ref_id', e); ocf('ref_number', ''); fp.setFieldsValue({ ref_number: '' }); pr.getPOIMLOTListByRef(e); }} noRequired={true} />
          </Col>
        }
        {refBy_ref_id === '41' &&
          <Col lg={8} md={8} sm={12} xs={24}>
            <AntInput type="select" label="PO Ref No " name="ref_number" options={data.po_number_list} filter={true} onChange={(e) => ocf('ref_number', e)} noRequired={!refBy_ref_id} loading={st.getPOIMLOTListLoader} />
          </Col>
        }
        {refBy_ref_id === '42' &&
          <Col lg={8} md={8} sm={12} xs={24}>
            <AntInput type="select" label="IM Ref No " name="ref_number" options={data.im_number_list} filter={true} onChange={(e) => ocf('ref_number', e)} noRequired={!refBy_ref_id} loading={st.getPOIMLOTListLoader} />
          </Col>
        }
        {refBy_ref_id === '43' &&
          <Col lg={8} md={8} sm={12} xs={24}>
            <AntInput type="select" label="LOT No " name="ref_number" options={data.lot_number_list} filter={true} onChange={(e) => ocf('ref_number', e)} noRequired={!refBy_ref_id} loading={st.getPOIMLOTListLoader} />
          </Col>
        }
        <Col lg={allowRef ? 16 : 8} md={allowRef ? 16 : 8} sm={12} xs={24}>
          <AntInput type="select" label="Paid From" name="paid_from_ref_id" options={data.paid_from_list} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('paid_from_ref_id', e) }} />
        </Col>
        <Col lg={8} md={8} sm={refBy_ref_id ? 24 : 12} xs={24}>
          <AntInput type="number" step={0} comma={true} className="hide-arrow number-text-right" label="Amount" name="amount" placeholder="e.g. 15000" onChange={(e) => ocf('amount', e)} />
        </Col>
        {!multiRemarks &&
          <Col lg={24} md={24} sm={24} xs={24}>
            <AntInput label="Remarks" name="remarks" onChange={(e) => ocf('remarks', e)} noRequired={!devEXSetting.singleRemarksRequired} />
          </Col>
        }
      </Row>)//End return
  }//End render
}//Enc class
export default FieldsWithoutMulti;