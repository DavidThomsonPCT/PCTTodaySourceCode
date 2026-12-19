unit ufrmPendingWODataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, udmADOMPCS, cxLabel, cxTextEdit, cxDBEdit,
  cxControls, cxContainer, cxEdit, cxGroupBox, ExtCtrls, ImgList, ComCtrls,
  ToolWin, cxMaskEdit, cxDropDownEdit, cxCalendar, cxGraphics, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMemo, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  uGASBinder, dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter,
  cxLookAndFeelPainters, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinSilver, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSpringTime;

type
  TfrmPendingWODataEntry = class(TPCTSecureForm)
    tbButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    styOpenEdit: TcxEditStyleController;
    styReadOnly: TcxEditStyleController;
    imgLstButtonGlyphs: TImageList;
    pnlJobInfo: TPanel;
    gbJobInfo: TcxGroupBox;
    edPendingWoNumber: TcxDBTextEdit;
    lblWoNumber: TcxLabel;
    lblJobNumber: TcxLabel;
    edPart: TcxDBTextEdit;
    lblPart: TcxLabel;
    edJobNumber: TcxDBTextEdit;
    lblLotNumber: TcxLabel;
    edLotNumber: TcxDBTextEdit;
    lblContactName: TcxLabel;
    edContactName: TcxDBTextEdit;
    lblContactPhone: TcxLabel;
    pnlWOInfo: TPanel;
    gbWOInfo: TcxGroupBox;
    lblLoggedInBy: TcxLabel;
    edLoggedInBy: TcxDBTextEdit;
    lblLoggedInOn: TcxLabel;
    edLoggedInOn: TcxDBDateEdit;
    styRequired: TcxEditStyleController;
    cbCity: TcxDBLookupComboBox;
    lblCity: TcxLabel;
    cbRegion: TcxDBComboBox;
    cbApptDate: TcxDBDateEdit;
    lblRegion: TcxLabel;
    lblApptDate: TcxLabel;
    memoDescription: TcxDBMemo;
    memoComments: TcxDBMemo;
    lblDescription: TcxLabel;
    lblComments: TcxLabel;
    ToolButton1: TToolButton;
    btnMigratePendingWO: TToolButton;
    btnClosePendingWO: TToolButton;
    pnlFollowUp: TPanel;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpLevel1: TcxGridLevel;
    grdFollowUp: TcxGrid;
    edContactPhone: TcxDBTextEdit;
    ToolButton2: TToolButton;
    grdFollowUpDBTableView1ID: TcxGridDBColumn;
    grdFollowUpDBTableView1JobID: TcxGridDBColumn;
    grdFollowUpDBTableView1LogInDate: TcxGridDBColumn;
    grdFollowUpDBTableView1LoggedInBy: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1Comment: TcxGridDBColumn;
    grdFollowUpDBTableView1OldWorkOrderDate: TcxGridDBColumn;
    grdFollowUpDBTableView1NewWorkOrderDate: TcxGridDBColumn;
    grdFollowUpDBTableView1wonum: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure edContactNamePropertiesChange(Sender: TObject);
    procedure grdFollowUpDBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdFollowUpDBTableView1CanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure grdFollowUpDBTableView1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure grdFollowUpDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnClosePendingWOClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdFollowUpDBTableView1CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure edJobNumberEnter(Sender: TObject);
    procedure grdFollowUpDBTableView1ColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnMigratePendingWOClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    bPostSuccessful,
    bDataBaseHasBeenUpdated: Boolean;
  public
    { Public declarations }
    sPWONum : String;
    dtLastDateChange, dtNewDateOut : tDateTime;
  end;

var
  frmPendingWODataEntry: TfrmPendingWODataEntry;

implementation

{$R *.dfm}

uses  ufrmWorkOrder, ufrmGetWoNum, udmWorkOrder;

procedure TfrmPendingWODataEntry.FormCreate(Sender: TObject);
begin
  FormRev:= '1.2c';
  inherited;
//  WindowState:= wsMaximized;
  with dmADOMPCS do begin
    with tblCities do begin
      if not Active then
       Open;
    end;
    dmWorkorder.qryFollowup.Close;  //opened in load form, - only if we have a pending WO num.
  end;
  bPostSuccessful:= False;
  bDataBaseHasBeenUpdated:= False;
end;



procedure TfrmPendingWODataEntry.FormShow(Sender: TObject);
begin
  inherited;

  with dmWorkOrder do begin
    with qryPendingWODetail do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM PendingWorkOrders WHERE PendingWONum = ''' + sPWoNum + '''');
      Open;
      dtLastDateChange:= FieldByName('FollowUpDate').AsDateTime;
    end;
    with qryPendingFollowUp do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM ChangeLog_WorkorderPending WHERE woNum = ''' +  sPWoNum + '''');
      Open;
    end;
    if not dmADOMPCS.tblCities.Active then
      dmADOMPCS.tblCities.Open;
  end;
end;

procedure TfrmPendingWODataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
  with dmWorkorder do begin
    with qryPendingWODetail do begin
      if Active then begin
        Close;
        Open;
      end;   //if Active
    end;  // with pendingWODetial
    with qryFollowup do begin
      if Active then begin
        Close;
        Open;
      end;   //if Active
    end;  // with qryChangeLog
  end;  //with dmADOMPCS
end;

procedure TfrmPendingWODataEntry.btnClosePendingWOClick(Sender: TObject);
begin
  inherited;
  if sPWONum = '' then //new pending wo, nothing to close out.
    exit;

  if MessageDlg('Are you sure you want to close out this pending workorder?',
                mtConfirmation, [mbYES, mbNO],0) = mrYes then begin
    with dmWorkorder.qryPendingWODetail do begin
      Edit;
      FieldValues['Active']:= False;
      FieldValues['PendingWOClosed']:= Now;
      FieldValues['LastChangedDate']:= Now;
      FieldValues['LastChangedBy']:= GASBinder.UserID;
      Post;
      bDataBaseHasBeenUpdated:= True;
    end;
    MessageDlg('Pending workorder ' + sPWONum + ' successfully closed out.', mtInformation, [mbOK],0);
  end;
end;

// migrate pending to active workorders
procedure TfrmPendingWODataEntry.btnMigratePendingWOClick(Sender: TObject);
var sCity, sStAddress, sJobID, sSql, sNextWONum, sNewRangeWONum: String;
begin
  inherited;

  if MessageDlg('Are you sure you want to migrate this pending workorder?',
                mtConfirmation, [mbYES, mbNO],0) = mrNo then 
    Exit;
    
  with dmWorkorder.qrySearch do begin
    Close;
    SQL.Clear;
    sSql := 'SELECT Job_Location, StreetAdress, ctJobID FROM DataEntryView WHERE Jobnum = ' + edJobNumber.Text;
    sSql := sSql + ' AND part = ''' + edPart.Text + '''';
      
    SQL.Add(sSql);
    Open;
    sCity:= FieldByName('Job_Location').AsString;
    sStAddress:= FieldByName('StreetAdress').AsString; 
    sJobID := FieldByName('ctJobID').AsString;
    Close;
    SQL.Clear;
    SQL.Add('Select ID FROM Cities WHERE City = ''' + sCity + '''');
    Open;
    sCity:= FieldByName('ID').AsString;
    Close;
  end;

  // get next workorder for user.
  with dmWorkorder do begin
    qrySearch3.sql.Clear;
    qrySearch3.sql.Add('Select * from NextWONumber where UserID = ''' + gasBinder.UserID + '''');
    qrySearch3.Open;
    // get next wonum
    if qrySearch3.RecordCount > 0 then begin
      sNextWoNum := qrySearch3.FieldByName('NextWONum').AsString;

      // check the range... if necessary increment to next highest range
      if (StrToInt(sNextWonum) + 1 > qrySearch3.FieldByName('EndRange').AsInteger) then begin
        qrySearch2.sql.Clear;
        qrySearch2.sql.Add('Select * from NextWoNumber Order By EndRange DESC');
        qrySearch2.Open;

        // give user the next highest range of numbers.
        qrySearch3.Edit;
        qrySearch3.FieldByName('StartRange').AsInteger := qrySearch2.FieldByName('EndRange').AsInteger + 1;
        qrySearch3.FieldByName('EndRange').AsInteger   := qrySearch2.FieldByName('EndRange').AsInteger + 100;
        qrySearch3.Post;
      end;
    end;
  end; // end get next workorder


  frmGetWONum := TfrmGetWONum.Create(Self);
  frmGetWoNum.sWONum := sNextWoNum;
  frmGetWoNum.ShowModal;

  // update users next wonum if came from table
  if sNextWoNum = frmGetWoNum.sWONum then begin
    with dmWorkorder do begin
      qrySearch3.Edit;
      qrySearch3.FieldByName('NextWONum').AsInteger := StrToInt(sNextWonum) + 1;
      qrySearch3.Post;
    end;
  end
  else
    sNextWoNum := frmGetWoNum.sWONum;
  
  // insert into active workorders
  with dmWorkorder do begin
    tblWorkorder.Open;
    tblWorkorder.Insert;
    tblWorkorder.FieldByName('wonum').AsString  := sNextWoNum;
    tblWorkorder.FieldByName('jobnum').AsString := edJobNumber.Text;
    tblWorkorder.FieldByName('part').AsString   := edPart.Text;
    tblWorkorder.FieldByName('woapptdate').AsString         := cbApptDate.Text;   
    tblWorkorder.FieldByName('wologgedin').AsDateTime       := Now;
    tblWorkorder.FieldByName('woLastChangeBy').AsString     := gasBinder.UserID;
    tblWorkorder.FieldByName('woshippedBy').AsString        := gasBinder.UserID;
    tblWorkorder.FieldByName('woLastChangeDate').AsDateTime := Now;
    tblWorkorder.FieldByName('woCity').AsString        := sCity;
    tblWorkorder.FieldByName('woStAddress').AsString   := sStAddress;
    tblWorkorder.FieldByName('woJobID').AsString       := sJobID;
    tblWorkorder.FieldByName('woCreatedBy').AsString   := gasBinder.UserID;
    tblWorkorder.FieldByName('woLotNum').AsString      := edLotNumber.Text;
    tblWorkorder.FieldByName('woContactName').AsString := edContactName.Text;
    tblWorkorder.FieldByName('woContactOfficePhone').AsString := edContactPhone.Text;
    tblWorkorder.FieldByName('woRegion').AsString   := cbRegion.Text;
    tblWorkorder.FieldByName('woComments').AsString := qryPendingWODetail.FieldByName('Comments').AsString;
    tblWorkorder.FieldByName('woDescription').Value := qryPendingWODetail.FieldByName('Description').Value;
    tblWorkorder.Post;    
  end;

  // update pending workorder with new WO#
  with dmWorkorder.qryPendingWODetail do begin
    Open;
    Edit;
    FieldByName('wonum').AsString  := sNextWoNum;
    Post;
  end;

  // migrate any existing followup records
  with dmWorkorder do begin
    qrySearch2.Close;
    qrySearch2.SQL.Clear;
    qrySearch2.SQL.Add('SELECT * FROM ChangeLog WHERE fielda = ''PENDINGWO'' AND woNum = ''' + sPWONum + '''');
    qrySearch2.Open;

    while NOT qrySearch2.Eof do begin
      qrySearch2.insert;
      qrySearch2.FieldByName('WoNum').AsString  := sNextWoNum;
      qrySearch2.FieldByName('fielda').AsString := 'WORKORDER';
      if edPart.Text = '' then
        qrySearch2.FieldByName('JobID').AsString  :=  edJobNumber.Text
      else
        qrySearch2.FieldByName('JobID').AsString  :=  edJobNumber.Text + '-' + edPart.Text;
      qrySearch2.Post;
      qrySearch2.Next;
    end;
    
  end;
  

  // refresh workorder grids dataset
  frmWorkOrder.cxGrid1DBTableViewWorkOrder.DataController.DataSource.DataSet.Close;
  frmWorkOrder.cxGrid1DBTableViewWorkOrder.DataController.DataSource.DataSet.Open;

  // now close out this pending workorder
  btnClosePendingWO.Click;

  dmWorkorder.qrySearch.close;
  dmWorkorder.qrySearch2.close;
  dmWorkorder.qrySearch3.close;
  FreeAndNil(frmGetWoNum);
  Self.Close;
end;

procedure TfrmPendingWODataEntry.btnPostClick(Sender: TObject);
var
  I: Integer;
  bNewPendingWO: Boolean;
begin
  inherited;
  tbButtons.SetFocus;
  bPostSuccessful:= False;
  bNewPendingWO:= False;
  with dmWorkorder do begin
    
    with qryPendingWODetail do begin
      if (State = dsEdit) or (State = dsInsert) then begin
        for I := 0 to Self.ComponentCount - 1 do begin
          if Self.Components[I] is TcxCustomTextEdit then begin
            with Self.Components[I] as TcxCustomTextEdit do begin
              if Style.StyleController = styRequired then begin
                MessageDlg('Please complete all required fields before posting.',
                            mtError, [mbOK],0);
                SetFocus;  //to the offending component
                exit;
              end;  //if style = required
            end;  //with
          end;  //if is TcxCustomTextEdit
        end;  //for
        if State = dsInsert then
          bNewPendingWO:= True;
        if bNewPendingWO then begin          
         FieldValues['LoggedInDate']:= Now;
         FieldValues['LoggedInBy']:= GASBinder.UserID;
         FieldValues['Active']:= True;
        end;  //if new pending WO
        FieldValues['LastChangedDate']:= Now;
        FieldValues['LastChangedBy']:= GASBinder.UserID;
        Post;
        if bNewPendingWO then
          sPWONum:= FieldByName('PendingWONum').AsString;
        bDataBaseHasBeenUpdated:= True;
      end;  //if state = insert or edit
      
    end;  //with pendingWO
    with qryPendingFollowup do begin
      if (State = dsEdit) or (State = dsInsert) then begin
        if FieldByName('NewWorkOrderDate').IsNull then
          MessageDlg('Please enter a Next Follow Up date', mtError, [mbOK], 0)
        else if FieldByName('Comment').IsNull then
          MessageDlg('Please enter comments', mtError, [mbOK], 0)
        else begin
          with qryPendingWODetail do begin
            Edit;
            FieldByName('FollowUpDate').AsDateTime:= qryPendingFollowup.FieldByName('NewWorkOrderDate').AsDateTime;
            Post;
            bDataBaseHasBeenUpdated:= True;
          end;
          FieldValues['wonum'] := sPWONum;
          Post;
        end;
      end;  //if state = edit or insert
      if bNewPendingWO then begin //just created a new pending WO
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM ChangeLog_WorkorderPending WHERE woNum = ''' + sPWONum + '''');
        Open;
      end;  //if new pending wo
    end;  //with qryChangeLog
  end;  //with dmADOMPCS

  bPostSuccessful:= True;
end;

procedure TfrmPendingWODataEntry.edContactNamePropertiesChange(Sender: TObject);
begin
  inherited;
  with Sender as TcxCustomTextEdit do begin
    //if EditValue <> NULL then
    if Text <> '' then
      Style.StyleController:= styOpenEdit
    else
      Style.StyleController:= styRequired;
  end;
end;

procedure TfrmPendingWODataEntry.edJobNumberEnter(Sender: TObject);
begin
  inherited;
  {with TcxCustomTextEdit(Sender) do begin
    pctSecureStatusBar.Panels[1].Text:= 'Component SUID = ' + GetComponentSUID(Name);  //debug
  end; }
end;

procedure TfrmPendingWODataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  bNeedToPost: Boolean;
begin
  inherited;
  bNeedToPost:= False;
  with dmWorkorder.qryPendingWODetail do begin
    if state = dsEdit then
      bNeedToPost:= True;
  end;    // with
  with dmWorkorder.qryFollowup do begin
    if (state = dsEdit) or (State = dsInsert) then
      bNeedToPost:= True;
  end;    // with

  if bNeedToPost then
    if MessageDlg('You have data that has not been posted to the database.' + #10#13 +
                  '       Would you like to post this data now?', mtConfirmation,
                  [mbYes, mbNo], 0) = mrYes then begin
      btnPost.Click;
      if not bPostSuccessful then begin
        Action:= caNone;
        exit;
      end;
    end;   

  with dmWorkorder do begin
    qryPendingWODetail.Close;
    qryFollowup.Close;
  end;    // with
  if bDataBaseHasBeenUpdated then
    frmWorkOrder.PCTRefreshButton1.Click;
end;



procedure TfrmPendingWODataEntry.grdFollowUpDBTableView1CanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmPendingWODataEntry.grdFollowUpDBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmPendingWODataEntry.grdFollowUpDBTableView1CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if Sender.Columns[AViewInfo.Index].Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPendingWODataEntry.grdFollowUpDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if grdFollowUpDBTableView1.Controller.SelectedRowCount <> 0 then
    AAllow:= False;

  if not TcxGridDBTableView(Sender).DataController.DataSet.Active then begin
    AAllow:= False;
    exit;
  end;

  if (TcxGridDBTableView(Sender).DataController.DataSet.FieldByName('wonum').IsNull) and
     (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) then begin
    with TcxGridDBTableView(Sender).DataController.DataSet do begin
      FieldValues['Fielda']:= 'PENDINGWO';
      //FieldValues['JobID']:= sjobID;
      FieldValues['wonum']:= sPWONum;
      FieldValues['userlogged']:= GASBinder.UserID;
      FieldValues['datelogged']:= now;
    end;    // with
  end;
end;

procedure TfrmPendingWODataEntry.grdFollowUpDBTableView1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmPendingWODataEntry.grdFollowUpDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if grdFollowUpDBTableView1.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;


procedure TfrmPendingWODataEntry.mitmAboutClick(Sender: TObject);
begin
  //inherited;  //inherited clause will run in frmWorkOrderGrid.mitmAboutClick
//  frmWorkOrderGrid.mitmAboutClick(Sender);
end;

end.
