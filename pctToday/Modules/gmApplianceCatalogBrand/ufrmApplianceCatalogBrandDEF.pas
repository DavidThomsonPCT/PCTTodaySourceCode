unit ufrmApplianceCatalogBrandDEF;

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
  TfrmApplianceCatalogBrandDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsBrand: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlApplication: TJvCaptionPanel;
    edtBrand: TcxDBTextEdit;
    Label1: TLabel;
    datBrand: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datBrandBeforePost(DataSet: TDataSet);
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
  frmApplianceCatalogBrandDEF: TfrmApplianceCatalogBrandDEF;

implementation

uses uGasBinder, udmApplianceCatalogBrand;

{$R *.dfm}

procedure TfrmApplianceCatalogBrandDEF.acCancelExecute(Sender: TObject);
begin
  datBrand.Cancel;
end;

procedure TfrmApplianceCatalogBrandDEF.acNewExecute(Sender: TObject);
begin
  if datBrand.State in [dsEdit, dsInsert] then datBrand.Post;
  datBrand.Insert;
end;

procedure TfrmApplianceCatalogBrandDEF.acSaveExecute(Sender: TObject);
begin
  if datBrand.State in [dsEdit, dsInsert] then datBrand.Post;
end;

procedure TfrmApplianceCatalogBrandDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datBrand.Active and (datBrand.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmApplianceCatalogBrandDEF.datBrandBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Application').AsString) = 0 then
  begin
    MessageDlg('Please enter a Payment Application.', mtError, [mbYes], 0);
    Abort;
  end;
end;

procedure TfrmApplianceCatalogBrandDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datBrand.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datBrand.Post
    else
      datBrand.Cancel;
  end;
end;

procedure TfrmApplianceCatalogBrandDEF.FormShow(Sender: TObject);
begin
  datBrand.Close;
  datBrand.ParamByName('ID').Value := FID;
  datBrand.Open;
end;

end.



