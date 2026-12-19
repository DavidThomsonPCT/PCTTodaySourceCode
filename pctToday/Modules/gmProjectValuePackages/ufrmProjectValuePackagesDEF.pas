unit ufrmProjectValuePackagesDEF;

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
  dxUIAClasses, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmProjectValuePackagesDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsProjectValuePackages: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlProjectValuePackages: TJvCaptionPanel;
    datProjectValuePackages: TFDQuery;
    qryPackageInfo: TFDQuery;
    qryProjectOptions: TFDQuery;
    dsPackgeInfo: TDataSource;
    dsProjectOptions: TDataSource;
    Label1: TLabel;
    edtBuilder: TcxDBTextEdit;
    Label2: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label3: TLabel;
    edtOptionCode: TcxDBTextEdit;
    Label4: TLabel;
    edtDescription: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    tvProjectOptions: TcxGridDBTableView;
    lvProjectOptions: TcxGridLevel;
    grdProjectOptions: TcxGrid;
    tvProjectOptionsProjectID: TcxGridDBColumn;
    tvProjectOptionsValuePackageOptionsID: TcxGridDBColumn;
    tvProjectOptionsProjectOptionsID: TcxGridDBColumn;
    datProjectValuePackagesProjectID: TIntegerField;
    datProjectValuePackagesValuePackageOptionsID: TIntegerField;
    datProjectValuePackagesProjectOptionsID: TIntegerField;
    datProjectValuePackagesOptionCode: TStringField;
    datProjectValuePackagesDescription: TStringField;
    datProjectValuePackagesMainCategory: TStringField;
    tvProjectOptionsOptionCode: TcxGridDBColumn;
    tvProjectOptionsDescription: TcxGridDBColumn;
    tvProjectOptionsMainCategory: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure qryPackageInfoAfterOpen(DataSet: TDataSet);
    procedure datProjectValuePackagesNewRecord(DataSet: TDataSet);
  private
    FProjectID, FValuePackageOptionsID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ValuePackageOptionsID: integer read FValuePackageOptionsID write FValuePackageOptionsID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjectValuePackagesDEF: TfrmProjectValuePackagesDEF;

implementation

uses udmProjectValuePackages;

{$R *.dfm}

procedure TfrmProjectValuePackagesDEF.acCancelExecute(Sender: TObject);
begin
  datProjectValuePackages.Cancel;
end;

procedure TfrmProjectValuePackagesDEF.acNewExecute(Sender: TObject);
begin
  if datProjectValuePackages.State in [dsEdit, dsInsert] then datProjectValuePackages.Post;
  datProjectValuePackages.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmProjectValuePackagesDEF.acSaveExecute(Sender: TObject);
begin
  if datProjectValuePackages.State in [dsEdit, dsInsert] then datProjectValuePackages.Post;
end;

procedure TfrmProjectValuePackagesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProjectValuePackages.Active and (datProjectValuePackages.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProjectValuePackagesDEF.datProjectValuePackagesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('ValuePackageOptionsID').AsInteger := FValuePackageOptionsID;
end;

procedure TfrmProjectValuePackagesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProjectValuePackages.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProjectValuePackages.Post
    else
      datProjectValuePackages.Cancel;
  end;
end;

procedure TfrmProjectValuePackagesDEF.FormShow(Sender: TObject);
begin
  qryPackageInfo.Close;
  qryPackageInfo.ParamByName('ProjectOptionsID').AsInteger := FValuePackageOptionsID;
  qryPackageInfo.Open();


  qryProjectOptions.Close;
  qryProjectOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectOptions.Open;

  datProjectValuePackages.Close;
  datProjectValuePackages.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectValuePackages.Open;
end;

procedure TfrmProjectValuePackagesDEF.qryPackageInfoAfterOpen(
  DataSet: TDataSet);
begin
  FProjectID := DataSet.FieldByName('ProjectID').AsInteger;
end;

end.




