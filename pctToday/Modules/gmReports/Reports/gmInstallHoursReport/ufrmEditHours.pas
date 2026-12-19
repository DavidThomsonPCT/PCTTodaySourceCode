unit ufrmEditHours;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, ToolWin, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmEditHours = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    edHours: TcxTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sName, sDate, sTask, sJobNum, sPart, sHours, sSQL, sID : String;
  end;

var
  frmEditHours: TfrmEditHours;

implementation
uses udmInstallHours;

{$R *.dfm}

procedure TfrmEditHours.btnCancelClick(Sender: TObject);
begin
  inherited;
  edHours.Text := sHours;
 
  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmEditHours.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  sSQL := 'UPDATE Install_Hours SET '+sTask+' = '''+edHours.Text+''' WHERE EmployeeName = '''+sName+''' AND TrainingDate = '''+sDate+''' ';
  sSQL := sSQL + ' AND JobNum = '''+sJobNum+''' AND Part = '''+sPart+''' ';

  with dmInstallHours.ADOCommand1 do begin
    CommandText := sSQL;
    Execute;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmEditHours.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmEditHours.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmInstallHours.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT '+sTask+' AS  TotalHours FROM Install_Hours WHERE EmployeeName = '''+sName+''' AND TrainingDate = '''+sDate+''' ');
    sql.Add(' AND JobNum = '''+sJobNum+''' AND Part = '''+sPart+''' ');
//    Sql.Add('AND ID = '''+sID+''' ');
    Open;
    sHours := FieldValues['TotalHours'];
    edHours.Text := sHours;
    end;
end;

end.
