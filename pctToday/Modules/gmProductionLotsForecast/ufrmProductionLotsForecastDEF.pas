unit ufrmProductionLotsForecastDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, cxCurrencyEdit;

type
  TfrmProductionLotsForecastDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsProject: TDataSource;
    ToolButton1: TToolButton;
    pnlProductionLotsForecast: TJvCaptionPanel;
    datProject: TFDQuery;
    Label1: TLabel;
    edtBuilderName: TcxDBTextEdit;
    Label2: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label3: TLabel;
    edtStartMonth: TcxDBDateEdit;
    Label4: TLabel;
    edtForecastFinalizedAmount: TcxDBCurrencyEdit;
    Label5: TLabel;
    edtForecastUnitsPerMonth: TcxDBCurrencyEdit;
    cmdForecastShipDate: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datProjectAfterPost(DataSet: TDataSet);
    procedure edtStartMonthPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
  private
    FProjectID: integer;
    FUserID: String;
    function DateBackDated(const aDate: TDateTime): Boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductionLotsForecastDEF: TfrmProductionLotsForecastDEF;

implementation

uses udmProductionLotsForecast;

{$R *.dfm}

procedure TfrmProductionLotsForecastDEF.acCancelExecute(Sender: TObject);
begin
  datProject.Cancel;
end;

procedure TfrmProductionLotsForecastDEF.acSaveExecute(Sender: TObject);
begin
  if datProject.State in [dsEdit, dsInsert] then datProject.Post;
end;

procedure TfrmProductionLotsForecastDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProject.Active and (datProject.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmProductionLotsForecastDEF.DateBackDated(
  const aDate: TDateTime): Boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmProductionLotsForecastDEF.datProjectAfterPost(DataSet: TDataSet);
begin
  cmdForecastShipDate.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdForecastShipDate.Execute();
end;

procedure TfrmProductionLotsForecastDEF.edtStartMonthPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtStartMonth.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductionLotsForecastDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProject.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProject.Post
    else
      datProject.Cancel;
  end;
end;

procedure TfrmProductionLotsForecastDEF.FormShow(Sender: TObject);
begin
  datProject.Close;
  datProject.ParamByName('ProjectID').AsInteger := FProjectID;
  datProject.Open;
end;


end.



