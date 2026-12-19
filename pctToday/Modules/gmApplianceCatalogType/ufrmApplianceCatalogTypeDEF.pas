unit ufrmApplianceCatalogTypeDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes;

type
  TfrmApplianceCatalogTypeDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsType: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlApplication: TJvCaptionPanel;
    edtType: TcxDBTextEdit;
    Label1: TLabel;
    datType: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datTypeBeforePost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmApplianceCatalogTypeDEF: TfrmApplianceCatalogTypeDEF;

implementation

uses uGasBinder, udmApplianceCatalogType;

{$R *.dfm}

procedure TfrmApplianceCatalogTypeDEF.acCancelExecute(Sender: TObject);
begin
  datType.Cancel;
end;

procedure TfrmApplianceCatalogTypeDEF.acNewExecute(Sender: TObject);
begin
  if datType.State in [dsEdit, dsInsert] then datType.Post;
  datType.Insert;
end;

procedure TfrmApplianceCatalogTypeDEF.acSaveExecute(Sender: TObject);
begin
  if datType.State in [dsEdit, dsInsert] then datType.Post;
end;

procedure TfrmApplianceCatalogTypeDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datType.Active and (datType.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmApplianceCatalogTypeDEF.datTypeBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Application').AsString) = 0 then
  begin
    MessageDlg('Please enter a Payment Application.', mtError, [mbYes], 0);
    Abort;
  end;
end;

procedure TfrmApplianceCatalogTypeDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datType.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datType.Post
    else
      datType.Cancel;
  end;
end;

procedure TfrmApplianceCatalogTypeDEF.FormShow(Sender: TObject);
begin
  datType.Close;
  datType.ParamByName('ID').Value := FID;
  datType.Open;
end;

end.



