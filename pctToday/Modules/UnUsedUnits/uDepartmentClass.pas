(*-----------------------------------------------------------------------------
 uDepartmentClass
 This unit encapsulates the basic definition of departments and groups.  You can
 inherit from here for any specific requirements per department.

------------------------------------------------------------------------------*)
unit uDepartmentClass;

interface
uses Classes, Forms, dialogs;


// departments
type TDepartment = class(TComponent)
  public
     procedure NewDept(DeptName: String);
     procedure EditDept(DeptID: Integer);
     procedure DeleteDept(DeptID: Integer);
     function FindDept(DeptID: Integer): Boolean;
     procedure Set_ProdDay(ProdDayIndex: Integer);
     procedure Set_ProdFeet(DailyProdFeet: Integer);
     procedure Set_DailyOverlapFeet(DailyOverlapFeet: Integer);
     procedure Set_DailyOverlapAdj(DailyOverlapAdj: Integer);
     procedure Set_IsProcessed(IsProcessed: Boolean);
  protected
  private
    fDeptID: Integer;

    fDeptName: String;
    fGridViewVisible: Boolean;
    fProdDayIndex: Integer;      // production day index (day one=0, two = -1, tomorrow=1)
    fProdFeet: Integer;          // daily production amount (500)
    fDailyOverlapFeet: Integer;  // amount of daily overlap allowed  (125)
    fDailyOverlapAdj: Integer;   // amount of adjustment for daily overlap (%)
    fIsProcessed: Boolean;
    procedure Set_DeptID(DeptID: Integer);
    procedure Set_DeptName(DeptName: String);
  published
    property DeptID:Integer  read fDeptID write Set_DeptID;
    property DeptName:String read fDeptName write Set_DeptName;
    property GridViewVisible:Boolean read fGridViewVisible write Set_GridViewVisible;
    property ProdDayIndex:Integer read fProdDayIndex write Set_ProdDay;
    property DailyProdFeet: Integer read fProdFeet write Set_ProdFeet;
    property DailyOverlapFeet: Integer read fDailyOverlapFeet write set_DailyOverlapFeet;
    property DailyOverlapAdj: Integer read fDailyOverlapAdj write set_DailyOverlapAdj;
    property IsProcessed: Boolean read fIsProcessed write set_IsProcessed;
end;
var
  Department: TDepartment;

// departmental groups
type TGroup = class(TComponent)
  public
     procedure NewGroup(GroupName: String);
     procedure EditGroup(GroupID: Integer);
     procedure DeleteGroup(GroupID: Integer);

  protected
  private
    fDeptID: Integer;
    fGroupID: Integer;
    fGroupName: String;
    fGridViewVisible: Boolean;
    fGroupID: Integer;
    fGroupLeaderID: Integer;
    procedure Set_GroupID(GroupID: Integer);
    procedure Set_GroupName(GroupName: String);
  published
    property DeptID:Integer  read fDeptID write Set_DeptID;
    property GroupID:Integer  read fGroupID write Set_GroupID;
    property GroupName:String read fGroupName write Set_GroupName;
    property GridViewVisible:Boolean read fGridViewVisible write Set_GridViewVisible;
end;


var
  Group: TGroup;

implementation

uses ugasBinder, udmGasBinder;

//===================- TDepartment Methods -========================


procedure TDepartment.Set_DeptID(DeptID: Integer);
begin
  fDeptID := DeptID;
end;

procedure TDepartment.Set_DeptName(DeptName: String);
begin
  fDeptName := DeptName
end;

procedure TDepartment.NewDept(DeptName: String);
begin
  //
  Set_DeptName(DeptName);
end;

procedure TDepartment.EditDept(DeptID: Integer);
begin
  //
end;

procedure TDepartment.DeleteDept(DeptID: Integer);
begin
  //
end;

// locate department by ID: positions record pointer in table
function TDepartment.FindDept(DeptID: Integer): Boolean;
var sMsg:pAnsiChar;
begin
  Result := True;     // default success
  with dmgasbinder.tblUserDepts do begin
    if NOT FindKey([DeptID]) then begin
      Result := False;
      exit;      
    end;
  end;
end;


procedure TDepartment.Set_ProdDay(ProdDayIndex: Integer);
begin
  //
  fProdDayIndex := ProdDayIndex;
end;

procedure TDepartment.Set_ProdFeet(DailyProdFeet: Integer);
begin
  //
  fProdFeet := DailyProdFeet;
end;

procedure TDepartment.Set_DailyOverlapFeet(DailyOverlapFeet: Integer);
begin
  //
  fDailyOverlapFeet := DailyOverlapFeet;
end;

procedure TDepartment.Set_DailyOverlapAdj(DailyOverlapAdj: Integer);
begin
  fDailyOverlapAdj := DailyOverlapAdj;
end;

procedure TDepartment.Set_IsProcessed(IsProcessed: Boolean);
begin
  fIsProcessed := IsProcessed;
end;


//=============================- TGroup Methods -=====================
procedure TGroup.Set_GroupID(GroupID: Integer);
begin
  fGroupID := GroupID;
end;


procedure TGroup.Set_GroupName(GroupName: String);
begin
  fGroupName := GroupName;
end;

procedure TGroup.NewGroup(GroupName: String);
begin
  // add new group
end;

procedure TGroup.EditGroup(GroupID: Integer);
begin
  // edit group
end;

procedure TGroup.DeleteGroup(GroupID: Integer);
begin
  // delete group
end;

end.

//uses dmGasBinder;
//
//
//procedure TDepartment.Create;
//begin
////
//end;
//
//procedure TDepartment.Set_DeptID(DeptID: Integer);
//begin
//  fDeptID := DeptID;
//end;
//
//procedure TDepartment.Set_DeptName(DeptName: String);
//begin
//  fDeptName := DeptName
//end;
//
//procedure TDepartment.Set_GridViewVisible
//begin
//  fGridViewVisible := GridViewVisible
//end;

end.
