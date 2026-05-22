<FormRefNumber 
    label="PO Number" 
    name="po_number" 
    placeholder="Please type PO Number" 
     
    value={st.formValues.po_number}
    data={st.data.po_number}
    onChange={(e) => this.onChangeField('po_number', e)}
    onYearChange={(e) => this.onChangeField('po_number_edit_year', e)}
    closeEditTrigger={st.postLoader}//Close edit mode if it on
    //editLabel="Edit Ref Noss"
    //disableEdit="true" hide edit link
    //loader={st.getLoader || st.getUpdateLoader}
/>

data={st.data.po_number} has 
    - prefix (PO)
    - years - (years object for list)
