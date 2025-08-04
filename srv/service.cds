using { abaptrialRFC as rfc } from './external/abaptrialRFC';


service rfcService
{
    action createBP (header: rfc.DDIC.BAPI_EPM_BP_HEADER) returns rfc.BAPI_EPM_BP_CREATE.ResultType;
}