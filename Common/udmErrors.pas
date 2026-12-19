unit udmErrors;
{
  SHARED RESOURCE
}
interface

uses
  SysUtils, Classes, DB, ADODB, Dialogs, Forms, strUtils, uAppLog, ImgList,
  Controls, cxStyles, Variants, Windows, cxDBLookupComboBox, cxDBEdit, cxMemo,
  cxClasses, System.ImageList;

type
  TdmErrors = class(TDataModule)
    dsWOErrors: TDataSource;
    qryWOErrors: TADOQuery;
    dbErrors: TADOConnection;
    dsWORegions: TDataSource;
    qryWORegions: TADOQuery;
    ADOCommand1: TADOCommand;
    qrySearch: TADOQuery;
    imgLstButtonGlyphs: TImageList;
    dsCityRegions: TDataSource;
    qryCityRegions: TADOQuery;
    dsRptByDept: TDataSource;
    tblRptByDept: TADOTable;
    dsRptBySubDept: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryErrorJobList: TADOQuery;
    dsErrorJobList: TDataSource;
    dsErrorDataEntry: TDataSource;
    qryErrorDataEntry: TADOQuery;
    dsErrorReviews: TDataSource;
    qryErrorReviews: TADOQuery;
    dsErrorDepartment: TDataSource;
    tblErrorDepartment: TADOTable;
    dsErrorItems: TDataSource;
    qryErrorItems: TADOQuery;
    dsSpecificItem: TDataSource;
    qrySpecificItem: TADOQuery;
    dsMainError: TDataSource;
    qryMainError: TADOQuery;
    qryRptBySubDept: TADOQuery;
    dsSubDepts: TDataSource;
    qrySubDept: TADOQuery;
    dsSpecificError: TDataSource;
    qrySpecificError: TADOQuery;
    dsErrorCauses: TDataSource;
    qryErrorCause: TADOQuery;
    styRequired: TcxStyle;
    styNormal: TcxStyle;
    styInFocus: TcxStyle;
    dsDEErrorDepartment: TDataSource;
    tblDEErrorDepartment: TADOTable;
    dsDEErrorItems: TDataSource;
    qryDEErrorItems: TADOQuery;
    dsDESpecificItem: TDataSource;
    dsDEMainError: TDataSource;
    qryDEMainError: TADOQuery;
    qryDESpecificItem: TADOQuery;
    dsDESubDept: TDataSource;
    qryDESubDept: TADOQuery;
    dsDESpecificError: TDataSource;
    qryDESpecificError: TADOQuery;
    styHover: TcxStyle;
    dsSuggestedSolutions: TDataSource;
    qrySuggestedSolutions: TADOQuery;
    dsErrorCauseView: TDataSource;
    qryErrorCauseView: TADOQuery;
    dsErrorCauseChangeLog: TDataSource;
    qryErrorCauseChangelog: TADOQuery;
    dsSearch: TDataSource;
    dsCauseErrList: TDataSource;
    qryCauseErrList: TADOQuery;
    dsCauseSugSol: TDataSource;
    qryCauseSugSol: TADOQuery;
    dsErrorPolicy: TDataSource;
    qryErrorPolicy: TADOQuery;
    dsVendors: TDataSource;
    qryVendors: TADOQuery;
    dsVendorCommonCause: TDataSource;
    qryVendorCommonCause: TADOQuery;
    dsEmployees: TDataSource;
    qryEmployees: TADOQuery;
    dsEmplPositions: TDataSource;
    qryEmplPositions: TADOQuery;
    dsJobInfo: TDataSource;
    qryJobInfo: TADOQuery;
    dsErrorCosting: TDataSource;
    qryErrorCosting: TADOQuery;
    dsSecResponsibleDepts: TDataSource;
    qrySecResponsibleDepts: TADOQuery;
    dsUpdateTotals: TDataSource;
    qryUpdateTotals: TADOQuery;
    dsAllErrors: TDataSource;
    qryAllErrors: TADOQuery;
    dsGetPart: TDataSource;
    qryGetPart: TADOQuery;
    dsErrorDataEntry2: TDataSource;
    qryErrorDataEntry2: TADOQuery;
    dsDept: TDataSource;
    qryDept: TADOQuery;
    dsTask: TDataSource;
    qryTask: TADOQuery;
    dsReassign: TDataSource;
    qryReassign: TADOQuery;
    cxStyle1: TcxStyle;
    dbGasBinder: TADOConnection;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
    cxStyle2: TcxStyle;
    dsAllowErrorKey: TDataSource;
    qryAllowErrorKey: TADOQuery;
    dsPolicy: TDataSource;
    qryPolicy: TADOQuery;
    dsMDept: TDataSource;
    qryMDept: TADOQuery;
    dsSDept: TDataSource;
    qrySDept: TADOQuery;
    cxRed: TcxStyle;
    qryProcessCL: TADOQuery;
    dsProcessCL: TDataSource;
    dsAllowProcess: TDataSource;
    qryAllowProcess: TADOQuery;
    dsMainD: TDataSource;
    qryMainD: TADOQuery;
    dsSubD: TDataSource;
    qrySubD: TADOQuery;
    qryProcessStep: TADOQuery;
    dsProcessStep: TDataSource;
    updErrorStage: TADOCommand;
    stySelected: TcxStyle;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryWOErrorsBeforePost(DataSet: TDataSet);
    procedure qryErrorReviewsAfterInsert(DataSet: TDataSet);
    procedure qrySuggestedSolutionsAfterInsert(DataSet: TDataSet);
    procedure qryErrorCauseChangelogAfterInsert(DataSet: TDataSet);
    procedure qryErrorDataEntryPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure qryErrorReviewsAfterPost(DataSet: TDataSet);
    procedure qryErrorReviewsAfterCancel(DataSet: TDataSet);
    procedure qryReassignAfterInsert(DataSet: TDataSet);
    procedure qryPolicyAfterInsert(DataSet: TDataSet);
    procedure qryProcessCLAfterInsert(DataSet: TDataSet);
    procedure qryErrorDataEntryAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    vSearchValue: Variant;  // holder for search return values
    sOldServer, sServerArray_A, sServerArray_B: String;
    sServer: String;
    slAppParamsList: TStringList;
    function  GetAppParamValue(sParam: String): String;
    procedure SetDBServer(strDBServer: String);
  end;

var
  dmErrors: TdmErrors;

implementation

uses ufrmErrorDataEntry1, ugasBinder, udmGasBinder;
{$R *.dfm}

procedure TdmErrors.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER TdmErrors.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);                   // yes so set new value

  sOldServer := sServer + '\Document Management Share\';

  sServerArray_A := dmGasbinder.gasBinderPrefs.FieldValues['JobDocsServer1'];
  sServerArray_B := dmGasbinder.gasBinderPrefs.FieldValues['JobDocsServer2'];

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT TdmErrors.DataModuleCreate';
end;


function TdmErrors.GetAppParamValue(sParam: String): String;
var i: Integer;
    pName, pValue: String;
begin
  AppLog.msg := '  ENTER dmGasBinder.GetAppParamValue('+sParam+')';
  Result := '';
  pValue := '*not found*';                   // DEFAULT: param not found

  if slAppParamslist.Count > 0  then begin
   for i := 0 to slAppParamsList.Count - 1 do begin    // Iterate
     pName  := Copy(slAppParamsList[i], 0, Pos('=', slAppParamsList[i])-1);  // extract name
     // if this is the requested parameter
     if UpperCase(pName) = UpperCase(sParam) then begin
       pValue := Copy(slAppParamsList[i], Pos('=', slAppParamsList[i])+1, Length(slAppParamsList[i]));
       if Length(pValue) < 1 then    // if the value does not exist
         Result := '*unassigned*'    // assign value *unassigned*
       else
         // extract value
         Result := pValue;
       break;                         // got what we need, exit routine
     end;
   end;    // for
  end; //if

  AppLog.msg := '  EXIT dmGasBinder.GetAppParamValue('+sParam + ' = ' + Result + ')';
end;

procedure TdmErrors.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TdmErrors.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TADOConnection then
    begin
      with TADOConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= gasBinder.ExtractServerName(ConnectionString);
        ConnectionString:= StringReplace(ConnectionString,sServer,strDBServer,[]);
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT TdmErrors.SetDBServer(' + strDBServer + ')';
end;

procedure TdmErrors.qryErrorCauseChangelogAfterInsert(DataSet: TDataSet);
begin
  Dataset.FieldValues['EntryDate'] := Now;
  Dataset.FieldValues['EntryBy'] := gasBinder.UserID;
end;

// on post / update error...
procedure TdmErrors.qryErrorDataEntryAfterPost(DataSet: TDataSet);
begin
  updErrorStage.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('pcJobDataID').AsInteger;
  updErrorStage.Execute;
end;

procedure TdmErrors.qryErrorDataEntryPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
var
  sMsg: string;
begin
  AppLog.msg := 'ENTER dmGasBinder.UpdateError';

  sMsg := 'UPDATE ERROR('+Dataset.Name+'): '+ #10+#13+ e.ClassName + ' : ' + e.Message + #10+#13+'The dataset will be refreshed';
  MessageDlg('Database Update Error:'+ #10+#13+sMsg, mtError, [mbOK], 0);
  Action := daAbort;
  DataSet.Cancel;
  DataSet.Refresh;
  DataSet.Edit;
  AppLog.Msg := 'UPDATE ERROR('+Dataset.Name+'): '+ #10+#13+ e.ClassName + ' : ' + e.Message;
  AppLog.Msg := E.ClassName + ' : ' + e.Message;
  AppLog.msg := 'EXIT dmGasBinder.UpdateError';
end;

procedure TdmErrors.qryErrorReviewsAfterCancel(DataSet: TDataSet);
begin
  frmErrorDataEntry1.gvReviewItems.OptionsView.DataRowHeight := 0;
end;

procedure TdmErrors.qryErrorReviewsAfterInsert(DataSet: TDataSet);
begin
  Dataset.FieldValues['ErrorID']    := frmErrorDataEntry1.sErrorID;
  Dataset.FieldValues['ReviewedBy'] := gasBinder.UserID;
  Dataset.FieldValues['ReviewDate'] := Now;
  Dataset.FieldValues['LastchangeDate'] := Now;
  Dataset.FieldValues['LastchangeBy']   := gasBinder.UserID;
  frmErrorDataEntry1.bDataChanged       := True;
end;


procedure TdmErrors.qryErrorReviewsAfterPost(DataSet: TDataSet);
begin
  frmErrorDataEntry1.gvReviewItems.OptionsView.DataRowHeight := 0;
end;

procedure TdmErrors.qryPolicyAfterInsert(DataSet: TDataSet);
begin
  DataSet.FieldValues['ErrorID']          := frmErrorDataEntry1.sErrorID;
  DataSet.FieldValues['LoggedInDate']     := Now;
  DataSet.FieldValues['LoggedInBy']       := gasBinder.UserID;
  DataSet.FieldValues['Main_Dept']        := dmErrors.qryErrorDataEntry.FieldValues['MainDept'];
  DataSet.FieldValues['Sub_Dept']         := dmErrors.qryErrorDataEntry.FieldValues['SubDept'];
end;

procedure TdmErrors.qryProcessCLAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['LoggedInDate']   := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
  end;
end;

procedure TdmErrors.qryReassignAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['RequestedBy']    := gasBinder.UserID;
    FieldValues['RequestedDate']  := Now;
  end;
  frmErrorDataEntry1.btnPostReassign.Enabled := True;
  frmErrorDataEntry1.btnCancelReassign.Enabled := True;
end;

procedure TdmErrors.qrySuggestedSolutionsAfterInsert(DataSet: TDataSet);
begin
  Dataset.FieldValues['ErrorID']        := frmErrorDataEntry1.sErrorID;
  Dataset.FieldValues['CauseID']        := dmErrors.qryErrorDataEntry.FieldValues['CauseOfError'];
  Dataset.FieldValues['SuggestedBy']    := gasBinder.UserID;
  Dataset.FieldValues['DateSuggested']  := Now;
  Dataset.FieldValues['LastchangeDate'] := Now;
  Dataset.FieldValues['LastchangeBy']   := gasBinder.UserID;
  frmErrorDataEntry1.bDataChanged       := True;
  frmErrorDataEntry1.gvReviewItems.OptionsView.DataRowHeight := 5;
  frmErrorDataEntry1.gvReviewItems.Invalidate;
end;

procedure TdmErrors.qryWOErrorsBeforePost(DataSet: TDataSet);
var
  dsState, sMsg: String;
begin
  if dataset.state = dsInsert then
    dsState := 'Inserting '
  else
    dsState := 'Editing';
  // log transaction
  sMsg := dsState + ': Job #'+ dataset.fieldvalues['jobnum'];
  if dataset.fieldValues['part'] <> '' then
    sMsg := sMsg + '-' + dataset.fieldValues['part'];
  if (dataset.fieldValues['wonum'] <> '') AND (dataset.fieldValues['wonum'] <> NULL)then
    sMsg := sMsg + ' WO #' + dataset.fieldValues['wonum'];
  sMsg := sMsg + ' by ' + gasBinder.UserID  + ' on ' + DateTimeToStr(Now);
  AppLog.msg := sMsg;
end;

end.

