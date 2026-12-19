unit ufrmAddNewLaborRate;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, cxGraphics, cxDropDownEdit, cxCalendar, cxTextEdit,
  cxMaskEdit, cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmAddNewLaborRate = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    cbDepartment: TcxComboBox;
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cbDepartmentEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAddNewLaborRate: TfrmAddNewLaborRate;

implementation
uses ufrmLaborRates, udmMfgQuantities;

{$R *.dfm}

procedure TfrmAddNewLaborRate.btnCancelClick(Sender: TObject);
begin
  inherited;
     ToolBar1.SetFocus;
     cbDepartment.Clear;
end;

procedure TfrmAddNewLaborRate.btnPostClick(Sender: TObject);
begin
  inherited;
     Toolbar1.SetFocus;

     with dmMfgQuantities.qryManufLabor do begin
          Insert;
          FieldValues['Department'] := cbDepartment.Text;
          Post;
     end;
     btnPost.Enabled := False;
     btnCancel.Enabled := False;
end;

procedure TfrmAddNewLaborRate.cbDepartmentEnter(Sender: TObject);
begin
  inherited;
     cbDepartment.Properties.Items.Clear;
     with dmMfgQuantities.qrySearch do begin
        Close;
        SQL.Clear;
        Sql.Add('Select DISTINCT(Department) from Manuf_Reference_Labor ');
        Open;
        while not Eof do begin
          cbDepartment.Properties.Items.Add(FieldByName('Department').AsString);
          Next;
        end;    // while
      end;
end;

procedure TfrmAddNewLaborRate.FormCreate(Sender: TObject);
begin
  FormRev := '0.1a';
  inherited;

end;

procedure TfrmAddNewLaborRate.FormShow(Sender: TObject);
begin
  inherited;
     Toolbar1.SetFocus;
end;

end.
