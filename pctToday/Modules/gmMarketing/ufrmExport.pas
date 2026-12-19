unit ufrmExport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, dxCore,
  cxDateUtils;

type
  TfrmExport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Label1: TLabel;
    Label2: TLabel;
    cbExportDate: TcxDateEdit;
    edExportBy: TcxTextEdit;
    procedure cbExportDatePropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sIssue, sExportBy, sExportDate : String;
  end;

var
  frmExport: TfrmExport;

implementation
uses udmMarketing, uGasBinder, ufrmProgress, ufrmMarketing;

{$R *.dfm}

procedure TfrmExport.btnCancelClick(Sender: TObject);
begin
  inherited;
  cbExportDate.Clear;
end;

procedure TfrmExport.btnPostClick(Sender: TObject);
var errList:TStringList; errStr: ShortString; bHasErr: Boolean;
    J, iRecIndex, iContactID : Integer;
begin
  inherited;

  errList := TStringList.Create;
  // validate data
  bHasErr := False;
  if cbExportDate.Text = '' then begin
    errList.Add('Export Date');
    bHasErr := True;
  end;
    
  if errList.Count > 0 then begin
    errStr := 'You must fill out the following fields:'+#13+#10;
    for J := 0 to ErrList.Count - 1 do
      errStr := errStr + errList[J];
  
    MessageDlg(errStr, mtError, [mbOK], 0);
    exit
  end;

  //Assign delivery Information
  sExportBy   := edExportBy.Text;
  sExportDate := cbExportDate.Text;
  sIssue      := self.sIssue;

  //frmProgress := TfrmProgress.Create(Self);
//    with frmProgress do begin
//      frmProgress.lblCaption.caption   := 'Branding Export Information...';
//      frmProgress.lblStatement.caption := 'Please wait a moment while the export information is branded';
//      frmProgress.ProgressBar.Max := frmMarketing.gvEMarketing.DataController.FilteredRecordCount;
//      frmProgress.Show;
//      Application.ProcessMessages;
//    end;
//
//    with frmMarketing.gvEMarketing.DataController do begin
//      Dataset.First;
//      for J := 0 to frmMarketing.gvEMarketing.DataController.FilteredRecordCount - 1 do begin
//        iRecIndex := FilteredRecordIndex[J];
//        iContactID:= GetValue(iRecIndex, frmMarketing.gvEMarketingID.Index);
//
//        dmMarketing.ADOCommand1.CommandText := 'Update mpcs.dbo.Marketing_EMarketing_History Set '
//                                         + ' ExportDate =''' + sExportDate + ''','
//                                         + ' ExportBy ='''   + sExportBy + ''','
//                                         + ' Where ContactID ='     + IntToStr(iContactID)
//                                         + ' AND Issue =''' + sIssue + '''';
//        dmMarketing.ADOCommand1.Execute;
//        frmProgress.ProgressBar.StepBy(1);
//        frmProgress.ProgressBar.Refresh;
//      end; 
//    end;
//
//    frmProgress.Close;
//    FreeAndNil(frmProgress);
//    errList.Free;
//    Self.Close;
end;


procedure TfrmExport.cbExportDatePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  edExportBy.Text := gasBinder.UserID;
end;

procedure TfrmExport.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

end.
