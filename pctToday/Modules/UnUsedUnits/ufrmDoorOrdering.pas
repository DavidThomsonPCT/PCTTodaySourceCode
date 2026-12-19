unit ufrmDoorOrdering;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxGraphics, cxDropDownEdit, cxMaskEdit,
  cxCalendar, StdCtrls, DB;

type
  TfrmDoorOrdering = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    edDoors: TcxDBTextEdit;
    edDrawerFaces: TcxDBTextEdit;
    edPullouts: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbDoorOrderDate: TcxDBDateEdit;
    dbDoorDueDate: TcxDBDateEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edDDP: TcxDBTextEdit;
    edDoorVendor: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edDoorsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoorsExit(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure PostLaborRates;
    procedure edDoorsEditing(Sender: TObject; var CanEdit: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sAction1, sAction2 : string;
    iDoors, iDrawers, iPullouts, iDDPTotal : Integer;
  end;

var
  frmDoorOrdering: TfrmDoorOrdering;

implementation
uses udmMfgQuantities, uGasBinder, ufrmMfgQuantities, udmManufQuantities;

{$R *.dfm}

procedure TfrmDoorOrdering.edDoorsEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDoorOrdering.edDoorsExit(Sender: TObject);
begin
  inherited;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edPullouts.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPullouts.Text);

  iDDPTotal := iDoors + iDrawers + iPullouts;
  edDDP.Text := IntToStr(iDDPTotal);
end;

procedure TfrmDoorOrdering.edDoorsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_Return then key := VK_Tab;
end;

procedure TfrmDoorOrdering.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmDoorOrdering.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;

  with dmMfgQuantities.qryDoorQuantities do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM MfgQuantities WHERE JobID LIKE '''+sJobID+''' ');
    Open;
    if RecordCount > 0 then sAction1 := 'EDIT' else sAction1 := 'INSERT';

end;

   with dmMfgQuantities.qryDoorOrdering do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT *  FROM PCJobData WHERE ID LIKE '''+sJobID+''' ');
    Open;
  end;

  with dmMfgQuantities.qryDoorTasks do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT *  FROM MfgDeptTasks WHERE JobID LIKE '''+sJobID+''' ');
    Open;
    if RecordCount > 0 then sAction2 := 'EDIT' else sAction2 := 'INSERT';
  end;

  if edDoors.Text = '' then iDoors := 0 else iDoors := StrToInt(edDoors.Text);
  if edDrawerFaces.Text = '' then iDrawers := 0 else iDrawers := StrToInt(edDrawerFaces.Text);
  if edPullouts.Text = '' then iPullouts := 0 else iPullouts := StrToInt(edPullouts.Text);

  iDDPTotal := iDoors + iDrawers + iPullouts;
  edDDP.Text := IntToStr(iDDPTotal);
end;

procedure TfrmDoorOrdering.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmMfgQuantities.qryDoorQuantities.Cancel;
  dmMfgQuantities.qryDoorOrdering.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmDoorOrdering.btnPostClick(Sender: TObject);
var sSql, sTaskID : string;
begin
  inherited;
  Toolbar1.SetFocus;

  //post Door Order Dates
  with dmMfgQuantities.qryDoorOrdering do begin
    Edit;
    Post;
  end;

  //post Door Quantities
  with dmMfgQuantities.qryDoorQuantities do begin
    if sAction1 = 'EDIT' then begin
      Edit;
      Post;
      end;
    if sAction1 = 'INSERT' then begin
      Edit;
      FieldValues['LoggedInDate']:= Now;
      FieldValues['LoggedInBy']  := gasBinder.UserID;
      FieldValues['JobID']       := sJobID;
      Post;
      end;
  end;

  //MfgDeptTask record with the following values
  if sAction2 = 'EDIT' then begin
    with dmMfgQuantities.qryDoorTasks do begin
      Edit;
      FieldValues['CDR_DoorReceive_TotalQty']     := edDDP.Text;
      FieldValues['CDR_DoorBoring_TotalQty']      := edDDP.Text;
      FieldValues['CDR_DoorSanding_TotalQty']     := edDDP.Text;
      Post;
    end;
  end;

  if (sAction2 = 'INSERT') and (dmMfgQuantities.qryDoorTasks.State in [dsEdit]) then begin
    with dmMfgQuantities.qryDoorTasks do begin
    Edit;
    //FACE FRAME QUANTITIES
    FieldValues['JobID']                        := sJobID;
    FieldValues['CDR_DoorReceive_TotalQty']     := edDDP.Text;
    FieldValues['CDR_DoorBoring_TotalQty']      := edDDP.Text;
    FieldValues['CDR_DoorSanding_TotalQty']     := edDDP.Text;
    //MUST POST COMPLETED QUANTITIES OF 0 TO ALL TASKS
    //FACEFRAME
  FieldValues['FF_Cutting_Completed']               := '0';
  FieldValues['FF_Kitting_Completed']               := '0';
  FieldValues['FF_Assembly_Completed']              := '0';
  FieldValues['FF_BeadedOpenings_Completed']        := '0';
  FieldValues['FF_ShapeSandRaisedPanels_Completed'] := '0';
  FieldValues['FF_CutGlueRaisedPanels_Completed']   := '0';
  FieldValues['FF_ShakerPanels_Completed']          := '0';
  FieldValues['FF_Flutes_Completed']                := '0';
  FieldValues['FF_Corbels_Completed']               := '0';
  FieldValues['FF_PulloutShelves_Completed']        := '0';
  //MILLING
  FieldValues['Mil_SheetGoods_Completed']           := '0';
  FieldValues['Mil_NailStretchToes_Completed']      := '0';
  FieldValues['Mil_DrawerCutting_Completed']        := '0';
  FieldValues['Mil_DrawerDado_Completed']           := '0';
  FieldValues['Mil_EdgeBand_Completed']             := '0';
  //NAILING
  FieldValues['Nail_Stacking_Completed']            := '0';
  FieldValues['Nail_CustomNail_Completed']          := '0';
  FieldValues['Nail_ProductNail_Completed']         := '0';
  FieldValues['Nail_Sanding_Completed']             := '0';
  FieldValues['Nail_PanelEnds_Completed']           := '0';
  //CDR
  FieldValues['CDR_DoorReceive_Completed']          := '0';
  FieldValues['CDR_DoorBoring_Completed']           := '0';
  FieldValues['CDR_DoorSanding_Completed']          := '0';
  FieldValues['CDR_CutGluePanels_Completed']        := '0';
  FieldValues['CDR_AssembleDetailPanels_Completed'] := '0';
  //FINAL ASSEMBLY
  FieldValues['Final_DrawerBox_Completed']          := '0';
  FieldValues['Final_DrawerFaceSlide_Completed']    := '0';
  FieldValues['Final_DrawerInstall_Completed']      := '0';
  FieldValues['Final_FinalInspection_Completed']    := '0';
  Post;
  end;
  PostLaborRates;
  end;

{**************************************** Manuf Post ****************************************************************************}

//Search for existing door records
with dmManufQuantities.qryDoors do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE JobID LIKE '''+sJobID+''' AND Task_ID Between 21 AND 23 ORDER BY Task_ID ');
    Open;
    if RecordCount > 0 then begin  //begin edit if records exist
    First;
    while not Eof do begin
      sTaskID := FieldValues['Task_ID'];
      sSql := ' UPDATE Manuf_Task_Quantities SET TotalQty = '''+frmMfgQuantities.VarNullToZero(edDDP.Text)+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
      dmMfgQuantities.ADOCommand1.CommandText := sSql;
      dmMfgQuantities.ADOCommand1.Execute;
      Next;
    end;
  end
  else begin //else insert records
     //post Door Receiving
    with dmManufQuantities.ADOCommand1 do begin
       try
         dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty) ' +
               'VALUES('''+sJobID+''',21,'''+frmMfgQuantities.VarNullToZero(edDDP.Text)+''',0)');
         Execute;
       except
         Cancel;
       end;
    end;

   //post Door Boring
    with dmManufQuantities.ADOCommand1 do begin
       try
         dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty) ' +
                'VALUES('''+sJobID+''',22,'''+frmMfgQuantities.VarNullToZero(edDDP.Text)+''',0)');
         Execute;
       except
         Cancel;
       end;
    end;

   //post Door Sanding
    with dmManufQuantities.ADOCommand1 do begin
       try
         dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (JobID,Task_ID,TotalQty,CompletedQty) ' +
                'VALUES('''+sJobID+''',23,'''+frmMfgQuantities.VarNullToZero(edDDP.Text)+''',0)');
         Execute;
       except
         Cancel;
       end;
    end;
  end;
end;


  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmDoorOrdering.PostLaborRates;
var sDoorReceiving, sDoorReceivingBL, sDoorBoring, sDoorBoringBL, sDoorSanding, sDoorSandingBL, sSql :String;
begin

     with dmMfgQuantities.qryLaborRates do begin
       Close;
       sql.Clear;
       sql.Add('SELECT TOP(1)Baseline_UnitsPerHour, Task_Time_MinsPerUnit FROM Manuf_Reference_Labor WHERE Task_Group = ''Door Receiving''  ');
       Open;
       sDoorReceiving   := FieldValues['Task_Time_MinsPerUnit'];
       sDoorReceivingBL := FieldValues['Baseline_UnitsPerHour'];
     end;

     with dmMfgQuantities.qryLaborRates do begin
       Close;
       sql.Clear;
       sql.Add('SELECT TOP(1)Baseline_UnitsPerHour, Task_Time_MinsPerUnit  FROM Manuf_Reference_Labor WHERE Task_Group = ''Door Boring''  ');
       Open;
       sDoorBoring    := FieldValues['Task_Time_MinsPerUnit'];
       sDoorBoringBL  := FieldValues['Baseline_UnitsPerHour'];
     end;

     with dmMfgQuantities.qryLaborRates do begin
       Close;
       sql.Clear;
       sql.Add('SELECT TOP(1)Baseline_UnitsPerHour, Task_Time_MinsPerUnit  FROM Manuf_Reference_Labor WHERE Task_Group = ''Door Sanding'' ');
       Open;
       sDoorSanding   := FieldValues['Task_Time_MinsPerUnit'];
       sDoorSandingBL := FieldValues['Baseline_UnitsPerHour'];
     end;

     sSql := ' UPDATE MfgDeptTasks SET  CDR_DoorReceive_Baseline = '''+sDoorReceivingBL+''', CDR_DoorReceive_LaborRate = '''+sDoorReceiving+''' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

     sSql := ' UPDATE MfgDeptTasks SET  CDR_DoorBoring_Baseline = '''+sDoorBoringBL+''', CDR_DoorBoring_LaborRate = '''+sDoorBoring+''' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

     sSql := ' UPDATE MfgDeptTasks SET  CDR_DoorSanding_Baseline = '''+sDoorSandingBL+''', CDR_DoorSanding_LaborRate = '''+sDoorSanding+''' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;
end;

end.
