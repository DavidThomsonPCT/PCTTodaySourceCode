unit ufrmDoorStyles;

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
  cxDBLookupComboBox;

type
  TfrmDoorStyles = class(TForm)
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
    tvDoorStyles: TcxGridDBTableView;
    lvDoorStyles: TcxGridLevel;
    grdDoorStyles: TcxGrid;
    dsDoorStyles: TDataSource;
    tvDoorStylesID: TcxGridDBColumn;
    tvDoorStylesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datDoorStyles: TFDQuery;
    qryOptionsPricingDoors: TFDQuery;
    dsOptionsPricingDoors: TDataSource;
    tvDoorStylesOptionsPricingID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvDoorStylesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datDoorStylesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String; const aOPID: Integer): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorStyles: TfrmDoorStyles;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmDoorStyles.acCancelExecute(Sender: TObject);
begin
  datDoorStyles.Cancel;
end;

procedure TfrmDoorStyles.acNewExecute(Sender: TObject);
begin
  if datDoorStyles.State in [dsEdit, dsInsert] then datDoorStyles.Post;
  datDoorStyles.Append;
end;

procedure TfrmDoorStyles.acPostExecute(Sender: TObject);
begin
  if datDoorStyles.State in [dsEdit, dsInsert] then datDoorStyles.Post;
  datDoorStyles.Close;
  datDoorStyles.Open;
end;

procedure TfrmDoorStyles.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datDoorStyles.Active and (datDoorStyles.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmDoorStyles.AlreadyExists(const aDescription: String; const aOPID: Integer): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.ParamByName('OptionsPricingID').Value := aOPID;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmDoorStyles.datDoorStylesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString, DataSet.FieldByName('OptionsPricingID').AsInteger) then
  begin
    MessageDlg('This Door Style already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmDoorStyles.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDoorStyles.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorStyles.Post
    else
      datDoorStyles.Cancel;
  end;
end;

procedure TfrmDoorStyles.FormShow(Sender: TObject);
begin
  qryOptionsPricingDoors.Close;
  qryOptionsPricingDoors.Open();

  datDoorStyles.Close;
  datDoorStyles.Open();
end;

procedure TfrmDoorStyles.tvDoorStylesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
