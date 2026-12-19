unit ufrmDepartmentEmails;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDropDownEdit, cxCurrencyEdit;

type
  TfrmDepartmentEmails = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    tvEmails: TcxGridDBTableView;
    lvEmails: TcxGridLevel;
    grdEmails: TcxGrid;
    dsDepartmentEmails: TDataSource;
    qryAlreadyExists: TFDQuery;
    datDepartmentEmails: TFDQuery;
    tvEmailsID: TcxGridDBColumn;
    tvEmailsDepartment: TcxGridDBColumn;
    tvEmailsEmail: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvEmailsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datDepartmentEmailsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDepartment, aEmail: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDepartmentEmails: TfrmDepartmentEmails;

implementation

uses udmShopErrors;

{$R *.dfm}

procedure TfrmDepartmentEmails.acCancelExecute(Sender: TObject);
begin
  datDepartmentEmails.Cancel;
end;

procedure TfrmDepartmentEmails.acNewExecute(Sender: TObject);
begin
  if datDepartmentEmails.State in [dsEdit, dsInsert] then datDepartmentEmails.Post;
  datDepartmentEmails.Append;
end;

procedure TfrmDepartmentEmails.acPostExecute(Sender: TObject);
begin
  if datDepartmentEmails.State in [dsEdit, dsInsert] then datDepartmentEmails.Post;
  datDepartmentEmails.Close;
  datDepartmentEmails.Open;
end;

procedure TfrmDepartmentEmails.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datDepartmentEmails.Active and (datDepartmentEmails.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmDepartmentEmails.AlreadyExists(const aDepartment, aEmail: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Department').AsString := aDepartment;
  qryAlreadyExists.ParamByName('Email').AsString := aEmail;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmDepartmentEmails.datDepartmentEmailsBeforePost(DataSet: TDataSet);
begin
  if datDepartmentEmails.State in [dsInsert] then
  begin
    if AlreadyExists(DataSet.FieldByName('Department').AsString,
      DataSet.FieldByName('Email').AsString) then
    begin
      MessageDlg('This Dept / Email already exists.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmDepartmentEmails.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDepartmentEmails.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDepartmentEmails.Post
    else
      datDepartmentEmails.Cancel;
  end;
end;

procedure TfrmDepartmentEmails.FormShow(Sender: TObject);
begin
  datDepartmentEmails.Close;
  datDepartmentEmails.Open;
end;

procedure TfrmDepartmentEmails.tvEmailsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
