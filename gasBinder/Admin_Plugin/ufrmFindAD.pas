unit ufrmFindAD;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmFindAD = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    qryAD: TADODataSet;
    dsAD: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    edtAD: TEdit;
    tvUserID: TcxGridDBColumn;
    tvFirstName: TcxGridDBColumn;
    tvLastName: TcxGridDBColumn;
    tvEmail: TcxGridDBColumn;
    tvdepartment: TcxGridDBColumn;
    tvDeptID: TcxGridDBColumn;
    tvtitle: TcxGridDBColumn;
    tvdisplayName: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styHeader: TcxStyle;
    styOdd: TcxStyle;
    tvtelephoneNumber: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtADEnter(Sender: TObject);
    procedure edtADExit(Sender: TObject);
    procedure edtADChange(Sender: TObject);
  private
    { Private declarations }
    userPrincipalName: String;
  public
    { Public declarations }
  end;

function FindAD(AArgs: String; var auserPrincipalName: String): Boolean;

implementation

{$R *.dfm}

uses udmGASBinder;

function FindAD(AArgs: String; var auserPrincipalName: String): Boolean;
var
  frmFindAD: TfrmFindAD;
begin
  Result := false;
  auserPrincipalName := '';

  frmFindAD := TfrmFindAD.Create(Application);
  with frmFindAD do
  begin
    edtAD.Text := aArgs;
    try
      qryAD.Close;
      qryAD.Parameters.ParamByName('SEARCH').Value := edtAD.Text;
      qryAD.Open;
      if qryAD.RecordCount = 1 then
      begin
        auserPrincipalName := qryAD.FieldByName('userPrincipalName').AsString;
        Result := true;
      end else
      begin
        if ShowModal = mrOk then
        begin
          auserPrincipalName := userPrincipalName;
          Result := true;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindAD.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindAD.edtADChange(Sender: TObject);
begin
  if Length(Trim(edtAD.Text)) > 0 then
  begin
    qryAD.Close;
    qryAD.Parameters.ParamByName('SEARCH').Value := edtAD.Text;
    qryAD.Open;
  end;
end;

procedure TfrmFindAD.edtADEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindAD.edtADExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindAD.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryAD.Active then qryAD.Close;
end;

procedure TfrmFindAD.btnOkClick(Sender: TObject);
begin
  userPrincipalName := qryAD.FieldByName('userPrincipalName').AsString;
  ModalResult := mrOk;
end;

end.
