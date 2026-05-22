import React, { Component } from 'react'
import { Row, Col } from 'antd';
import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
import LoginForm from '../../partials/login';
import RegistrationForm from '../../partials/registration';
import ForgetPassword from '../../partials/forget-password';
import ResetPassword from '../../partials/reset-password';
import Footer from '../../../home/footer';
import '../mutualStyles.less';
import "./styles.less";

// const videoFile = require('../../video/login-bg-video.mp4');


class Screen1 extends Component {
  render() {
    const stv_ad = this.props.stv.app_data;
    const st = this.props.formObj;
    const resetPassData = this.props.resetPassData;
    return (
      <React.Fragment>
        <div className="screen2">
          <div className="container-scr-2">
            <Row gutter={0}>
              <Col lg={10} md={24} sm={24} xs={24} className="trans">
                <div className="form-section">
                  <div className="w-full">
                    <img src={`${process.env.PUBLIC_URL}/img/${stv_ad.logo_v}`} alt="Logo" width="114px" />
                    {resetPassData ? <ResetPassword user_id={resetPassData} /> :
                      <span>
                        {st.loginForm &&
                          <React.Fragment>
                            <h1 className="heading">Login</h1>
                            <LoginForm changeForm={(formName) => this.props.changeForm(formName)} />
                          </React.Fragment>
                        }
                        {st.registrationForm &&
                          <React.Fragment>
                            <h1 className="heading">Registration</h1>
                            <RegistrationForm changeForm={(formName) => this.props.changeForm(formName)} />
                          </React.Fragment>
                        }
                        {st.forgetPassword &&
                          <React.Fragment>
                            <h1 className="heading">Forget Password</h1>
                            <ForgetPassword changeForm={(formName) => this.props.changeForm(formName)} />
                          </React.Fragment>
                        }
                      </span>}
                  </div>
                </div>
              </Col>
              <Col lg={14} md={24} sm={24} xs={24} className="bg-section trans">
              </Col>
            </Row>

          </div>
        </div>
        <div className="screen2-footer">
          <div className="login-footer-bar">
            <Footer />
          </div>
        </div>
      </React.Fragment>
    )//End return
  }//End render
}//End class
export default connect(StoreGet)(Screen1);