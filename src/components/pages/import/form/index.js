import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';

class ImportForm extends Component {
  render() {
    return (
      <div>
        <PageTitle
          titleIcon="las la-file-import"
          titleSpan="Import"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-ship', label: 'Import' },
            { iconLas: 'las la-file-import', label: 'Import Form' }
          ]}
        />
        <div className="container">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.
        </div>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default ImportForm;
