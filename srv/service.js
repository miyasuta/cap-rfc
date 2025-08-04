const cds = require('@sap/cds')

module.exports = class rfcService extends cds.ApplicationService { async init() {
 const rfc = await cds.connect.to('abaptrialRFC');

  this.on ('createBP', async (req) => {
    console.log('On createBP', req.data)
    const result = await rfc.BAPI_EPM_BP_CREATE({HEADERDATA: req.data.header});
    console.log('result: ', result);
    return result;
  })

  return super.init()
}}
