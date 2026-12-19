unit ufrmErrorLoader;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Menus, cxLookAndFeelPainters, cxButtons, cxListBox, udmADOMPCS, dxSkinsCore,
  dxSkinsDefaultPainters, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue;

type
  TfrmErrorLoader = class(TForm)
    cbDeptCategory: TcxLookupComboBox;
    lblGroup: TLabel;
    cbDepartment: TcxLookupComboBox;
    lblDept: TLabel;
    Label1: TLabel;
    cbErrorCategory: TcxLookupComboBox;
    lbxSelected: TcxListBox;
    lbxAvailable: TcxListBox;
    lblSelected: TLabel;
    lblAvailable: TLabel;
    btnLoadAll: TcxButton;
    btnLoadSelected: TcxButton;
    btnClearSelected: TcxButton;
    btnClearAll: TcxButton;
    btnCancel: TcxButton;
    btnSave: TcxButton;
    procedure btnLoadClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbDeptCategoryExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnClearAllClick(Sender: TObject);
    procedure btnLoadAllClick(Sender: TObject);
    procedure btnLoadSelectedClick(Sender: TObject);
    procedure btnClearSelectedClick(Sender: TObject);
    procedure lbxSelectedClick(Sender: TObject);
    procedure lbxAvailableClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure lbxAvailableDblClick(Sender: TObject);
    procedure lbxSelectedDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    slErrorIDs,
    slErrorDescriptions: TStringList;
    sDeptCatFilter,
    sDeptCodeFilter,
    sErrorCatFilter,
    sErrorCodeFilter,
    sErrorCodeViewFilter: String;
    procedure RefreshForm;
    procedure ClearErrorBoxes;
    procedure LoadErrorBoxes;
  public
    { Public declarations }
  end;

var
  frmErrorLoader: TfrmErrorLoader;

implementation


{$R *.dfm}

procedure TfrmErrorLoader.btnClearSelectedClick(Sender: TObject);
begin
  if lbxSelected.ItemIndex >= 0 then begin
    lbxAvailable.Items.Add(lbxSelected.Items[lbxSelected.ItemIndex]);
    lbxSelected.DeleteSelected;
  end;
end;

procedure TfrmErrorLoader.btnLoadAllClick(Sender: TObject);
var
  I: Integer;
begin
  with lbxAvailable do begin
    for I := 0 to Items.Count - 1 do
      lbxSelected.Items.Add(Items[I]);
    Items.Clear;
  end;
end;

procedure TfrmErrorLoader.btnLoadClick(Sender: TObject);
{var
  sStatement: String;
  iNumPosted: Integer;}
begin
  {iNumPosted:= 0;
  with dmADOMPCS do begin
    //tblErrDeptCode.Close;
//    tblErrDeptCode.Filter:= 'CatID = ''MF''';
//    tblErrDeptCode.Filtered:= True;
//    tblErrDeptCode.Open;
//    while not tblErrDeptCode.Eof do begin
//      tblErrorCategories.Close;
//      tblErrorCategories.Filter:= 'DeptID = ''' + tblErrDeptCode.FieldByName('DeptID').AsString + '''';
//      tblErrorCategories.Filtered:= True;
//      tblErrorCategories.Open;
      tblErrorCategories.First;
      while not tblErrorCategories.Eof do begin
        //loop through desc's..
        tblErrorCodeDescriptions.First;
        while not tblErrorCodeDescriptions.Eof do begin
          with qryTest do begin
            Close;
            SQL.Clear;
            sStatement:= 'SELECT * FROM ErrorCodeLookups WHERE ErrorCatID = ''' +
                       tblErrorCategories.FieldByName('ErrorCatID').AsString +
                       ''' AND ErrorID = ''' +
                       tblErrorCodeDescriptions.FieldByName('ErrorID').AsString + '''';
            SQL.Add(sStatement);
            Open;
            if Eof then begin
              tblErrorCodeLookups.Insert;
              tblErrorCodeLookups.FieldValues['ErrorID']:= tblErrorCodeDescriptions.FieldValues['ErrorID'];
              tblErrorCodeLookups.FieldValues['ErrorCatID']:= tblErrorCategories.FieldValues['ErrorCatID'];
              tblErrorCodeLookups.Post;
              Inc(iNumPosted);
            end;
          end;
          lblPosted.Caption:= 'Posted ' + IntToStr(iNumPosted) + ' records';
          Application.ProcessMessages;
          tblErrorCodeDescriptions.Next;
        end;

        tblErrorCategories.Next;
      end;
      //tblErrDeptCode.Next;
    //end;
  end; }
end;

procedure TfrmErrorLoader.btnLoadSelectedClick(Sender: TObject);
begin
  if lbxAvailable.ItemIndex >= 0 then begin
    lbxSelected.Items.Add(lbxAvailable.Items[lbxAvailable.ItemIndex]);
    lbxAvailable.DeleteSelected;
  end;
end;

procedure TfrmErrorLoader.btnSaveClick(Sender: TObject);
var
  I,
  iErrorIndex:Integer;
  sErrorID: String;
begin
  with dmADOMPCS.ADOCommand1 do begin
    CommandText:= 'DELETE FROM ErrorCodeLookups WHERE ErrorCatID = ''' +
                  cbErrorCategory.EditValue + '''';
    Execute;
  end;
  with dmADOMPCS.tblErrorCodeLookups do begin
    Close;
    Open; //refresh data after deleting....
    for I := 0 to lbxSelected.Items.Count - 1 do begin
      sErrorID:= lbxSelected.Items[I];
      iErrorIndex:= slErrorDescriptions.IndexOf(sErrorID);
      sErrorID:= slErrorIDs[iErrorIndex];
      Insert;
      FieldValues['ErrorCatID']:= cbErrorCategory.EditValue;
      FieldValues['ErrorID']:= sErrorID;
      Post;
    end;
  end;
  MessageDlg('Selections successfully saved.', mtInformation, [mbOK], 0);
end;

procedure TfrmErrorLoader.cbDeptCategoryExit(Sender: TObject);
begin
  RefreshForm;
end;

procedure TfrmErrorLoader.ClearErrorBoxes;
begin
  //clear contents of both pick boxes
  lbxSelected.Items.Clear;
  lbxAvailable.Items.Clear;
end;

procedure TfrmErrorLoader.btnCancelClick(Sender: TObject);
begin
  RefreshForm;
end;

procedure TfrmErrorLoader.btnClearAllClick(Sender: TObject);
var
  I: Integer;
begin
  with lbxSelected do begin
    for I := 0 to Items.Count - 1 do
      lbxAvailable.Items.Add(Items[I]);
    Items.Clear;
  end;
end;

procedure TfrmErrorLoader.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  with dmADOMPCS do begin
    tblErrDeptCategory.Filter := sDeptCatFilter;
    tblErrDeptCode.Filter := sDeptCodeFilter;
    tblErrorCategories.Filter := sErrorCatFilter;
    tblErrorCodeDescriptions.Filter := sErrorCodeFilter;
    tblErrorCodeView.Filter := sErrorCodeViewFilter;
  end;
  Action:= caFree;
end;

procedure TfrmErrorLoader.FormCreate(Sender: TObject);
begin
  if slErrorIDs = nil then
    slErrorIDs:= TStringList.Create;
  if slErrorDescriptions = nil then
    slErrorDescriptions:= TStringList.Create;
  with dmADOMPCS do begin
    sDeptCatFilter := tblErrDeptCategory.Filter;
    sDeptCodeFilter := tblErrDeptCode.Filter;
    sErrorCatFilter := tblErrorCategories.Filter;
    sErrorCodeFilter := tblErrorCodeDescriptions.Filter;
    sErrorCodeViewFilter := tblErrorCodeView.Filter;
  end;
end;

procedure TfrmErrorLoader.FormShow(Sender: TObject);
begin
  slErrorIDs.Clear;
  slErrorDescriptions.Clear;
  with dmADOMPCS do begin
    tblErrDeptCategory.Open;
    with tblErrorCodeDescriptions do begin
      Open;
      while not Eof do begin
        slErrorIDs.Add(FieldByName('ErrorID').AsString);
        slErrorDescriptions.Add(FieldByName('Description').AsString);
        Next;
      end;
      First;
    end;
  end;
end;

procedure TfrmErrorLoader.lbxAvailableClick(Sender: TObject);
begin
  lbxSelected.ClearSelection;
end;

procedure TfrmErrorLoader.lbxAvailableDblClick(Sender: TObject);
begin
  btnLoadSelected.Click;
end;

procedure TfrmErrorLoader.lbxSelectedClick(Sender: TObject);
begin
  lbxAvailable.ClearSelection;
end;

procedure TfrmErrorLoader.lbxSelectedDblClick(Sender: TObject);
begin
  btnClearSelected.Click;
end;

procedure TfrmErrorLoader.LoadErrorBoxes;
var
  sErrorID: String;
  iErrorIndex,
  I: Integer;
begin
  //load pick list boxes.
  ClearErrorBoxes;
  with dmADOMPCS.tblErrorCodeLookups do begin
    Close;
    Filter:= 'ErrorCatID = ''' + cbErrorCategory.EditValue + '''';
    Filtered:= True;
    Open;
    while not Eof do begin
      sErrorID:= FieldByName('ErrorID').AsString;
      iErrorIndex:= slErrorIDs.IndexOf(sErrorID);
      sErrorID:= slErrorDescriptions[iErrorIndex];
      lbxSelected.Items.Add(sErrorID);
      Next;
    end;
  end;
  for I := 0 to slErrorDescriptions.Count - 1 do begin
    if lbxSelected.Items.IndexOf(slErrorDescriptions[I]) < 0 then
      lbxAvailable.Items.Add(slErrorDescriptions[I]);
  end;
end;

procedure TfrmErrorLoader.RefreshForm;
var
  sFilter: String;
begin
  with dmADOMPCS do begin
    if cbDeptCategory.Text = '' then begin
      tblErrDeptCode.Close;
      tblErrorCategories.Close;
      cbErrorCategory.EditValue:= NULL;
      cbDepartment.EditValue:= NULL;
      btnSave.Enabled:= False;
      ClearErrorBoxes;
      //tblErrorCodeLookups.Close;
      //tblErrorCodeDescriptions.Close;
    end else begin
      sFilter:= 'CatID = ''' + cbDeptCategory.EditValue + '''';
      with tblErrDeptCode do begin
        if Filter <> sFilter then begin
          Filter:= sFilter;
          Filtered:= True;
        end;
        if not Active then
          Open;
      end;
      if cbDepartment.Text = '' then begin
        tblErrorCategories.Close;
        btnSave.Enabled:= False;
        cbErrorCategory.EditValue:= NULL;
        ClearErrorBoxes;
      end else begin
        sFilter:= 'DeptID = ''' + cbDepartment.EditValue + '''';
        with tblErrorCategories do begin
          if Filter <> sFilter then begin
            Filter:= sFilter;
            Filtered:= True;
          end;
          if not Active then
            Open;
        end;
        if cbErrorCategory.Text = '' then begin
          ClearErrorBoxes;
          btnSave.Enabled:= False;
        end else begin
          LoadErrorBoxes;
          btnSave.Enabled:= True;
        end;
      end;
    end;
  end;
end;


end.
