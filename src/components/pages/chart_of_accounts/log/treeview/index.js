import React, { Component } from 'react';
import { Row, Col, Button, Popconfirm } from 'antd';
import { GetObjectFromArr } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import COAViewDetails from '../viewDetails';
import COAFormModal from '../../form/formModal';
import TreeViewTypeCategory from './type_caetgory';
import TreeViewTypeWithoutCategory from './type_without_category';
import { connect } from 'react-redux';
import StoreGet from '../../../../../store/get';

class COAListTreeView extends Component {
  constructor(props) {
    super(props);
    this.state = {
      selectedData: {},
      updatedDataInView: false,
      // editModalData: {},
      viewDetailsLoader: false
    }//End state
  }//End constructor

  treeViewOnSelect = (keys) => {
    if (keys.length > 0) {
      let id = keys[0].split('-')[0];
      id = id.split('%');
      if (id[0] === 'id') {
        let selectedRow = GetObjectFromArr(id[1], 'id', this.props.listData);
        // let updatedRow = this.props.onClickItem(selectedRow);//Updated with item
        // this.setState({ selectedData: updatedRow ? updatedRow : selectedRow });
        this.setState({ selectedData: selectedRow });
      }//End if condition
    } else {
      this.setState({ selectedData: {} });
    }//End if condition
  };

  render() {
    const listData = this.props.listData;
    // console.log(SortArrayByKey(listData,'ac_name'));
    const st = this.state;
    return (
      <div>
        <Row gutter={window.rowGutter}>
          <Col lg={12} md={12} sm={12} xs={24}>
            <div className="treeview-container" id="scroll-style-1">
              <ScreenLoader active={this.props.loader}>
                {this.props.loader &&
                  <div className="treeview-loading-content">
                    <div className="detail-no-preview">
                      <div>
                        <i className="las la-sync"></i>
                        <p>{this.props.loader ? 'Loading data, Please wait...' : 'Connection Error, Please check your internet connection.'}</p>
                      </div>
                    </div>
                  </div>
                }
                {(listData && Object.keys(listData).length === 0) &&
                  <div className="treeview-loading-content">
                    <div className="detail-no-preview">
                      <div>
                        <i className="las la-inbox"></i>
                        <p>No data found</p>
                      </div>
                    </div>
                  </div>
                }
                {listData &&
                  <React.Fragment>
                    {
                      this.props.stv.st.addCOA.treeviewCategoryAsParentGroup ?
                        <TreeViewTypeCategory data={listData} accountTypeList={this.props.accountTypeList} onSelect={this.treeViewOnSelect} categorySuffix={this.props.stv.st.addCOA.treeviewCategoryAsSuffix} /> :
                        <TreeViewTypeWithoutCategory data={listData} accountTypeList={this.props.accountTypeList} onSelect={this.treeViewOnSelect} categorySuffix={this.props.stv.st.addCOA.treeviewCategoryAsSuffix} />
                    }
                  </React.Fragment>
                }


              </ScreenLoader>
            </div>
          </Col>
          <Col lg={12} md={12} sm={12} xs={24}>
            <div className="treeview-details-container m-t-mv-10">
              <COAViewDetails id={st.selectedData.id}
                getLoader={(e) => this.setState({ viewDetailsLoader: e })}
                data={st.updatedDataInView}
              // loader={this.props.getItemLoader}
              />
              {!st.viewDetailsLoader && (st.selectedData.ac_name && st.selectedData.default_ac !== 'true') &&
                <React.Fragment>
                  <div className="p-t-10 text-right">
                    <Popconfirm title="Are you sure to delete this Account?" placement="top" onConfirm={() => this.props.deleteCOAData(st.selectedData.id)} okText="Yes" cancelText="No">
                      <Button className="btn-md" disabled={this.props.getItemLoader} loading={this.props.deleteLoaderStatus}>Delete Account</Button>
                    </Popconfirm>
                    &nbsp;|&nbsp;
                    <Button className="btn-md" disabled={this.props.getItemLoader || this.props.deleteLoaderStatus} onClick={() => { this.setState({ showEditModal: true }) }}>Edit Account</Button>
                  </div>
                  <COAFormModal visible={st.showEditModal} onClose={() => this.setState({ showEditModal: false })} id={st.selectedData.id} updateCOAData={(e) => {
                    this.props.updateCOAData({ ...st.selectedData, ...e }); this.setState({ selectedData: { ...st.selectedData, ...e }, updatedDataInView: { ...st.selectedData, ...e } });
                    // this.props.callGetItemDetailsFunc(e) 
                  }} />
                </React.Fragment>
              }
            </div>
          </Col>
        </Row>
      </div>
    );//End return
  }//End render
  componentDidUpdate(prevProps) {
    //It's true false action on Delete function response
    if (prevProps.makeEmptyviewDataOnDelete !== this.props.makeEmptyviewDataOnDelete) {
      this.setState({ selectedData: {} });
    }//end if condition
  }//End componentDidUpdate
}//End class

export default connect(StoreGet)(COAListTreeView);