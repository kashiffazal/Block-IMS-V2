import { arraySum, FloatNumber } from './index';
const POSOS = {
   calculateBrokeryAndSukri: (brokeryDetails, amount, selectedQty, sukriType, sukriRatio, sukriFixed, bags, totalQuantity, decimalPoint) => {
      // console.log(brokeryDetails);
      //console.log(selectedQty);
      //console.log(totalQuantity);
      if (!brokeryDetails) { return false }
      let brokerCount = Object.keys(brokeryDetails.broker_ref_id).length;
      let fixedSukriPerBorkerAmount = false;
      if(sukriType === '2'){//Fixed sukri
         let perFixed = (sukriFixed / totalQuantity);
         let currentFixedSukri = (perFixed * selectedQty);
         fixedSukriPerBorkerAmount = (currentFixedSukri / brokerCount);
      }//End if condition

      brokeryDetails.broker_cal = {};
      brokeryDetails.sukri_cal = {};
      brokeryDetails.broker_cal_decimal = {};
      brokeryDetails.sukri_cal_decimal = {};
      let brokery = [];
      let brokeryDecimal = [];
      let sukri = [];
      let sukriDecimal = [];
      let calAmount = 0;
      Object.keys(brokeryDetails.broker_ref_id).map((item, i) => {
         if (brokeryDetails.brokery_type_ref_id[item] === '3') {//Percentage
            calAmount = (amount * brokeryDetails.brokery[item]) / 100;
            //console.log(amount +' + '+ brokeryDetails.brokery[item]  +' / 100 ');
         }//End if condition
         if (brokeryDetails.brokery_type_ref_id[item] === '2') {//Per kg rate
            calAmount = selectedQty * brokeryDetails.brokery[item];
         }//End if condition
         if (brokeryDetails.brokery_type_ref_id[item] === '4') {//Fixed Amount
            let brokeryRatio = ((selectedQty / totalQuantity) * 100);
            calAmount = ((brokeryDetails.brokery[item] * brokeryRatio) / 100);
            if(calAmount > brokeryDetails.brokery[item]){calAmount = brokeryDetails.brokery[item];}//End if condition
         }//End if condition
         if (brokeryDetails.brokery_type_ref_id[item] === '1') {//Per Bags
            calAmount = bags * brokeryDetails.brokery[item];
         }//End if condition

         brokery[i] = calAmount;
         brokeryDecimal[i] = FloatNumber(brokery[i], decimalPoint.floatDecimalPoint, decimalPoint.floatDecimalFixed);

         sukri[i] = fixedSukriPerBorkerAmount ? fixedSukriPerBorkerAmount : ((brokeryDecimal[i] * sukriRatio) / 100);
         sukriDecimal[i] = FloatNumber(sukri[i], decimalPoint.floatDecimalPoint, decimalPoint.floatDecimalFixed);

         brokeryDetails.broker_cal[item] = calAmount;
         brokeryDetails.sukri_cal[item] = fixedSukriPerBorkerAmount ? fixedSukriPerBorkerAmount : ((calAmount * sukriRatio) / 100);

         brokeryDetails.broker_cal_decimal[item] = brokeryDecimal[i];
         brokeryDetails.sukri_cal_decimal[item] = sukriDecimal[i];
         return true
      });
      brokeryDetails.total = arraySum(brokery);
      brokeryDetails.each = brokery.join();
      brokeryDetails.sukriType = sukriType;
      brokeryDetails.sukriRatio = sukriRatio;
      brokeryDetails.sukriFixed = sukriFixed;
      brokeryDetails.sukri = (sukriType === '2') ? (fixedSukriPerBorkerAmount * brokerCount) : ((brokeryDetails.total * sukriRatio) / 100);

      brokeryDetails.totalDecimal = FloatNumber(arraySum(brokeryDecimal), decimalPoint.floatDecimalPoint, decimalPoint.floatDecimalFixed);
      brokeryDetails.sukriDecimal = FloatNumber(arraySum(sukriDecimal), decimalPoint.floatDecimalPoint, decimalPoint.floatDecimalFixed);

      return brokeryDetails;
   }//End function
}//End MultiFielsServeces
export default POSOS;