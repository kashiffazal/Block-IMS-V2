import React, { Component } from 'react';
import { Tabs } from 'antd';
import EXListGroupComplete from './exListGroupComplete';
import EXListGroupPartial from './exListGroupPartial';

const { TabPane } = Tabs;

class ExpenseLog extends Component {
  state = {
    newDataAfterChangeGroupStatus: {}
  }//End Status

  render() {
    const st = this.state;
    const pr = this.props;
    return (
      <Tabs type="card" defaultActiveKey="1" tabPosition={window.mobileScreen ? 'top' : 'left'}>
        <TabPane tab={<span><i className="success-color las la-check-circle" /> Complete ({pr.count.groupCompleteCount})</span>} key="1">
          <EXListGroupComplete
            viewDetails={(row) => this.props.viewDetails(row)}
            viewGJEntry={(row) => this.props.viewGJEntry(row)}
            setCount={(e) => this.props.setCount({ ...pr.count, groupCompleteCount: e.groupCompleteCount })}
            newData={st.newDataAfterChangeGroupStatus}
          />
        </TabPane>
        <TabPane tab={<span><i className="pending-color las la-exclamation-circle" /> Partial ({pr.count.groupPartialCount})</span>} key="2">
          <EXListGroupPartial
            viewDetails={(row) => this.props.viewDetails(row)}
            viewGJEntry={(row) => this.props.viewGJEntry(row)}
            setCount={(e) => this.props.setCount({ ...pr.count, groupPartialCount: e.groupPartialCount })}
            newData={(row) => {
              this.setState({ newDataAfterChangeGroupStatus: row });
              this.props.setCount({
                ...pr.count,
                groupCompleteCount: (pr.count.groupCompleteCount + 1),
                groupPartialCount: (pr.count.groupPartialCount - 1)
              })
            }}
          />
        </TabPane>
      </Tabs>
    )//End return
  }//End render
}//End class
export default ExpenseLog;