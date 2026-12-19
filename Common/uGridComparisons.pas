unit uGridComparisons;

interface

uses
  classes, sysutils, cxGridDBTableView, cxGridCustomView, dialogs,
  cxCustomData, cxCalendar, cxGraphics, cxGridCustomTableView;

procedure CompareGridDatesByWeek(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);

procedure CompareGridDatesByMonth(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);

procedure CompareGridDatesByYear(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);

procedure CompareGridNullToBottom(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);

procedure CompareGridNullToTop(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);

procedure CustomCompareCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);

implementation

uses DateUtils, Variants, cxVariants;

procedure CompareGridDatesByWeek(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);
begin
  //compare grid vals by week
  if (Sender.Items[AItemIndex].Properties is TcxDateEditProperties) and
    (Sender.Items[AItemIndex].Tag = 1) and
    (Sender.Columns[AItemIndex].GroupIndex >= 0) then begin

    if (VarType(V1) = varDate) and (VarType(V2) = varDate) then
      Compare:= VarCompare(EndOfTheWeek(V1), EndOfTheWeek(V2))
    else
      CompareGridNullToBottom(Sender, ADataController, ARecordIndex1,
                              ARecordIndex2, AItemIndex, V1, V2, Compare);
  end else
    CompareGridNullToBottom(Sender, ADataController, ARecordIndex1,
                            ARecordIndex2, AItemIndex, V1, V2, Compare);
end;

procedure CompareGridDatesByMonth(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);

begin
  //compare grid vals by month
  if (Sender.Items[AItemIndex].Properties is TcxDateEditProperties) and
     (Sender.Items[AItemIndex].Tag = 2) and
     (Sender.Columns[AItemIndex].GroupIndex >= 0) then begin

    if (VarType(V1) = varDate) and (VarType(V2) = varDate)  then
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2))
    else
      CompareGridNullToBottom(Sender, ADataController, ARecordIndex1,
                              ARecordIndex2, AItemIndex, V1, V2, Compare);
  end else
    CompareGridNullToBottom(Sender, ADataController, ARecordIndex1,
                            ARecordIndex2, AItemIndex, V1, V2, Compare);
end;

procedure CompareGridDatesByYear(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);
begin
  //compare grid vals by year
  if (Sender.Items[AItemIndex].Properties is TcxDateEditProperties) and
     (Sender.Items[AItemIndex].Tag = 3) and
     (Sender.Columns[AItemIndex].GroupIndex >= 0) then begin
    if (VarType(V1) = varDate) and (VarType(V2) = varDate)  then
      Compare:= YearOf(V1) - YearOf(V2)
    else
      CompareGridNullToBottom(Sender, ADataController, ARecordIndex1,
                              ARecordIndex2, AItemIndex, V1, V2, Compare);
  end else
    CompareGridNullToBottom(Sender, ADataController, ARecordIndex1,
                            ARecordIndex2, AItemIndex, V1, V2, Compare);
end;

procedure CompareGridNullToBottom(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);
begin
  //compare grid vals, with null at the bottom.
  if (VarType(V1) = varNull) or (VarType(V2) = varNull) then
    Compare:= -(VarCompare(V1,V2))
  else
    Compare:= VarCompare(V1,V2);
end;

procedure CompareGridNullToTop(Sender: TcxGridDBTableView;
        ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
        AItemIndex: Integer; const V1, V2: Variant; out Compare: Integer);
begin
  //compare grid vals, with null at the bottom.
  if (VarType(V1) = varNull) or (VarType(V2) = varNull) then
    Compare:= -VarCompare(V1,V2)
  else
    Compare:= (VarCompare(V1,V2));
end;

procedure CustomCompareCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  for I := 0 to Sender.ItemCount - 1 do begin   // Iterate
    if (Pos(Sender.Items[I].Caption,AViewInfo.Text) = 1) and (Sender.Items[I].Tag = 3) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end else
        AViewInfo.Text := 'Year: (BLANK) ';
    end else if (Pos(Sender.Items[I].Caption,AViewInfo.Text) = 1) and (Sender.Items[I].Tag = 2) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        case AMonth of
          1: AViewInfo.Text := 'January';
          2: AViewInfo.Text := 'February';
          3: AViewInfo.Text := 'March';
          4: AViewInfo.Text := 'April';
          5: AViewInfo.Text := 'May';
          6: AViewInfo.Text := 'June';
          7: AViewInfo.Text := 'July';
          8: AViewInfo.Text := 'August';
          9: AViewInfo.Text := 'September';
          10: AViewInfo.Text := 'October';
          11: AViewInfo.Text := 'November';
          12: AViewInfo.Text := 'December';
        end;
        AViewInfo.Text:= AViewInfo.Text + ' ' + VarToStr(AYear);
      end;
    end else if (Pos(Sender.Items[I].Caption,AViewInfo.Text) = 1) and (Sender.Items[I].Tag = 1) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text:= 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end;
    end;
  end;    // for
end;
end.
 