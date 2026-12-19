unit ufrmShopHoursForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, StdCtrls,
  cxTextEdit, cxDBEdit, cxControls, cxContainer, cxEdit, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxMemo;

type
  TfrmShopHoursForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    Label15: TLabel;
    edShopHours: TcxDBTextEdit;
    ToolButton2: TToolButton;
    edStartDate: TcxDBDateEdit;
    edOrder: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    edSiteReady: TcxDBDateEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edPlannedShipped: TcxDBDateEdit;
    edPlannedInstall: TcxDBDateEdit;
    memDeliveryComments: TcxDBMemo;
    Label9: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edShopHoursPropertiesEditValueChanged(Sender: TObject);
    procedure edMfgDaysExit(Sender: TObject);
    procedure edStartDateExit(Sender: TObject);
    procedure edStartDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edStartDateEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sOldDate, sNewDate : String;
  end;

var
  frmShopHoursForm: TfrmShopHoursForm;

implementation
uses udmMfgQuantities, ufrmMfgQuantities, uGasBinder, ufrmChangeLog;

{$R *.dfm}

procedure TfrmShopHoursForm.btnCancelClick(Sender: TObject);
begin
  inherited;
     dmMfgQuantities.qryShopHours.Cancel;
     btnPost.Enabled     := True;
     btnCancel.Enabled   := True;
end;

procedure TfrmShopHoursForm.btnPostClick(Sender: TObject);
begin
  inherited;
     Toolbar1.SetFocus;
     with dmMfgQuantities.qryShopHours do begin
       Edit;
       Post;
     end;
     btnPost.Enabled := False;
     btnCancel.Enabled := False;
     self.Close;
end;

procedure TfrmShopHoursForm.edMfgDaysExit(Sender: TObject);
var sMfgStart, sDays, sSql, sDaysToAdd, sMfgComplete : String;
        dMfgStart, dDays, dMfgComplete, dDaysToAdd :TDateTime; fDayToAdd : Variant;
begin
  inherited;
//
//  if edMfgDays.Text = '' then begin
//   edCompleteDate.Text := NULL;
//   exit;
//  end;
//
//  dMfgStart     := StrToDate(edStartDate.Text);
//  fDayToAdd     := StrToFloat(edMfgDays.Text);
//
//  //find the date using MfgStart + Days in Mfg
//  with dmMfgQuantities.qrySearch do begin
//        Close;
//        sql.Clear;
//        sql.Add('SELECT MAX(CalendarDays) AS EndDate FROM ' );
//        sql.Add(' (SELECT TOP '+FloatToStr(fDayToAdd)+' CalendarDays FROM Calendar WHERE (CalendarDays >= '''+DateToStr(dMfgStart)+''') AND (OfficeWorkDays = ''Workday'')) AS Calendar_1');
//        Open;
//        end;
//        sMfgComplete := dmMfgQuantities.qrySearch.FieldValues['EndDate'];
//
//  edCompleteDate.Text   := sMfgComplete;
//  edMfgDays.Text        := fDayToAdd;
//
//  btnPost.Enabled       := True;
//  btnCancel.Enabled     := True;
end;

procedure TfrmShopHoursForm.edShopHoursPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
     btnPost.Enabled := True;
     btnCancel.Enabled := True;
end;

procedure TfrmShopHoursForm.edStartDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmShopHoursForm.edStartDateEnter(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crHourglass;
    if frmChangeLog = nil then
        frmChangeLog := TfrmChangeLog.Create(Self);

        with frmChangeLog do begin
          frmChangeLog.sJobID := self.sJobID;
          ShowModal;
          end;
        FreeAndNil(frmChangeLog);
        dmMfgQuantities.qryShopHours.Close;
        dmMfgQuantities.qryShopHours.Open;
        memDeliveryComments.SetFocus;
    Screen.Cursor := crArrow;
end;

procedure TfrmShopHoursForm.edStartDateExit(Sender: TObject);
var sSql, sMfgComplete : String; dMfgStart : Tdatetime; fDayToAdd : Variant;
begin
  inherited;

//  //update Target Complete Date
//  if edMfgDays.Text = '' then begin
//   edCompleteDate.Text := NULL;
//   exit;
//  end;
//
//  dMfgStart     := StrToDate(edStartDate.Text);
//  fDayToAdd     := StrToFloat(edMfgDays.Text);
//
//  //find the date using MfgStart + Days in Mfg
//  with dmMfgQuantities.qrySearch do begin
//        Close;
//        sql.Clear;
//        sql.Add('SELECT MAX(CalendarDays) AS EndDate FROM ' );
//        sql.Add(' (SELECT TOP '+FloatToStr(fDayToAdd)+' CalendarDays FROM Calendar WHERE (CalendarDays >= '''+DateToStr(dMfgStart)+''') AND (OfficeWorkDays = ''Workday'')) AS Calendar_1');
//        Open;
//        end;
//        sMfgComplete := dmMfgQuantities.qrySearch.FieldValues['EndDate'];
//
//  edCompleteDate.Text   := sMfgComplete;
//  edMfgDays.Text        := fDayToAdd;
//
//  btnPost.Enabled := True;
//  btnCancel.Enabled := True;
end;

procedure TfrmShopHoursForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
end;

procedure TfrmShopHoursForm.FormShow(Sender: TObject);
begin
  inherited;
     Toolbar1.SetFocus;
     btnPost.Enabled := True;
     btnCancel.Enabled := True;
     with dmMfgQuantities.qryShopHours do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM PCJobData ');
     Sql.Add('WHERE ID = ''' + sJobID + ''' ');
     Open;
     end;
     sOldDate := edStartDate.Text;
end;

end.
