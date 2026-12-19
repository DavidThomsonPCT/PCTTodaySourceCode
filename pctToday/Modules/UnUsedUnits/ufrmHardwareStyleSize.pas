unit ufrmHardwareStyleSize;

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
  TfrmHardwareStyleSize = class(TForm)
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
    tvHardwareStyleSize: TcxGridDBTableView;
    lvHardwareStyleSize: TcxGridLevel;
    grdHardwareStyleSize: TcxGrid;
    dsStyleSizeCenter: TDataSource;
    tvHardwareStyleSizeID: TcxGridDBColumn;
    tvHardwareStyleSizeDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datStyleSizeCenter: TFDQuery;
    tvHardwareStyleSizeHardwareApplicationID: TcxGridDBColumn;
    qryStyles: TFDQuery;
    dsStyles: TDataSource;
    qrySizes: TFDQuery;
    dsSizes: TDataSource;
    qryCenters: TFDQuery;
    dsCenters: TDataSource;
    tvHardwareStyleSizeColumn1: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareStyleSizeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datStyleSizeCenterBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aStyleID, aSizeID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareStyleSize: TfrmHardwareStyleSize;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmHardwareStyleSize.acCancelExecute(Sender: TObject);
begin
  datStyleSizeCenter.Cancel;
end;

procedure TfrmHardwareStyleSize.acNewExecute(Sender: TObject);
begin
  if datStyleSizeCenter.State in [dsEdit, dsInsert] then datStyleSizeCenter.Post;
  datStyleSizeCenter.Append;
end;

procedure TfrmHardwareStyleSize.acPostExecute(Sender: TObject);
begin
  if datStyleSizeCenter.State in [dsEdit, dsInsert] then datStyleSizeCenter.Post;
  datStyleSizeCenter.Close;
  datStyleSizeCenter.Open;
end;

procedure TfrmHardwareStyleSize.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datStyleSizeCenter.Active and (datStyleSizeCenter.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareStyleSize.AlreadyExists(const aStyleID, aSizeID: integer): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('StyleID').AsInteger := aStyleID;
  qryAlreadyExists.ParamByName('SizeID').AsInteger := aSizeID;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmHardwareStyleSize.datStyleSizeCenterBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('StyleID').AsInteger, DataSet.FieldByName('SizeID').AsInteger) then
  begin
    MessageDlg('This Hardware Style/Size already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHardwareStyleSize.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datStyleSizeCenter.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datStyleSizeCenter.Post
    else
      datStyleSizeCenter.Cancel;
  end;
end;

procedure TfrmHardwareStyleSize.FormShow(Sender: TObject);
begin
  qryStyles.Close;
  qryStyles.Open();

  qrySizes.Close;
  qrySizes.Open();

  qryCenters.Close;
  qryCenters.Open();

  datStyleSizeCenter.Close;
  datStyleSizeCenter.Open;
end;

procedure TfrmHardwareStyleSize.tvHardwareStyleSizeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
