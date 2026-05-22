import React, { Component } from 'react';
import { Button } from 'antd';
import COAFormModal from './formModal';

class COAForm extends Component {
  constructor(props) {
    super(props)
    this.state = { showModal: false }
  }//end constructor

  render() {
    return (
      <div>
        <Button className="btn-md addNewAccountBtn" type="primary" onClick={() => this.setState({ showModal: true })} disabled={this.props.listLoader}>Add New Account</Button>
        <COAFormModal visible={this.state.showModal} onClose={() => this.setState({ showModal: false })} addCOAData={this.props.addCOAData} />
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default COAForm;
