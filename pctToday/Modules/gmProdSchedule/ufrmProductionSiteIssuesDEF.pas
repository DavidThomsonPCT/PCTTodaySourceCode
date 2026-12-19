unit ufrmProductionSiteIssuesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DB, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit,
  cxDBEdit, cxLabel, cxCalendar, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit,
  System.UITypes, frxClass, frxDBSet, frCoreClasses, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, frxExportBaseDialog, frxExportPDF, System.IOUtils,
  cxBlobEdit, cxCheckBox, cxMemo, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmProductionSiteIssuesDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    dsRoomsList: TDataSource;
    pnlSiteIssues: TJvCaptionPanel;
    dsSiteConcerns: TDataSource;
    dsTypes: TDataSource;
    dsRoomNumbers: TDataSource;
    acNew: TAction;
    btnNew: TToolButton;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edtRoomName: TcxDBTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label8: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    Label9: TLabel;
    cbPlanRoomID: TcxDBLookupComboBox;
    cbIssueTypeID: TcxDBLookupComboBox;
    Bevel1: TBevel;
    mDescription: TcxDBMemo;
    mSolution: TcxDBMemo;
    dsJobInfo: TDataSource;
    qryRoomNumbers: TFDQuery;
    qryTypes: TFDQuery;
    qryRoomsList: TFDQuery;
    datSiteConcerns: TFDQuery;
    qryJobInfo: TFDQuery;
    datSiteConcernsID: TFDAutoIncField;
    datSiteConcernsJobID: TIntegerField;
    datSiteConcernsPlanRoomID: TIntegerField;
    datSiteConcernsIssueTypeID: TIntegerField;
    datSiteConcernsDescription: TStringField;
    datSiteConcernsSolution: TStringField;
    datSiteConcernsLoggedBy: TStringField;
    datSiteConcernsLoggedDate: TSQLTimeStampField;
    datSiteConcernsRoomName: TStringField;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    cbCategoryID: TcxDBLookupComboBox;
    Label1: TLabel;
    datSiteConcernsCategoryID: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datSiteConcernsNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datSiteConcernsBeforePost(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

const
  olMailItem = 0;
  olFormatHTML = 2;

var
  frmProductionSiteIssuesDEF: TfrmProductionSiteIssuesDEF;

implementation

{$R *.dfm}

uses udmProductionSiteIssues;

procedure TfrmProductionSiteIssuesDEF.acCancelExecute(Sender: TObject);
begin
  datSiteConcerns.Cancel;
end;

procedure TfrmProductionSiteIssuesDEF.acNewExecute(Sender: TObject);
begin
  datSiteConcerns.Insert;
  cbPlanRoomID.SetFocus;
end;

procedure TfrmProductionSiteIssuesDEF.acSaveExecute(Sender: TObject);
begin
  if datSiteConcerns.State in [dsInsert, dsEdit] then datSiteConcerns.Post;
end;

procedure TfrmProductionSiteIssuesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datSiteConcerns.Active and (datSiteConcerns.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProductionSiteIssuesDEF.datSiteConcernsBeforePost(DataSet: TDataSet);
begin
  if (Length(DataSet.FieldByName('Description').AsString) = 0) then
  begin
    MessageDlg('Please enter a Description.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProductionSiteIssuesDEF.datSiteConcernsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductionSiteIssuesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datSiteConcerns.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datSiteConcerns.State in [dsEdit, dsinsert] then datSiteConcerns.Post;
    end
    else
    begin
      datSiteConcerns.Cancel;
    end;
  end;
end;

procedure TfrmProductionSiteIssuesDEF.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryRoomsList.Close;
  qryRoomsList.ParamByName('AddendumID').AsInteger := qryJobInfo.FieldByName('ContractAddendumID').AsInteger;
  qryRoomsList.ParamByName('PlanID').AsInteger := qryJobInfo.FieldByName('PlanID').AsInteger;
  qryRoomsList.Open();

  qryRoomNumbers.Close;
  qryRoomNumbers.ParamByName('AddendumID').AsInteger := qryJobInfo.FieldByName('ContractAddendumID').AsInteger;
  qryRoomNumbers.ParamByName('PlanID').AsInteger := qryJobInfo.FieldByName('PlanID').AsInteger;
  qryRoomNumbers.Open();

  qryTypes.Close;
  qryTypes.Open();

  qryCategories.Close;
  qryCategories.Open();

  datSiteConcerns.Close;
  datSiteConcerns.ParamByName('ID').AsInteger := FID;
  datSiteConcerns.Open();
end;

end.
