unit StateMachine;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.TypInfo;

type
  TStateMachine<T> = class
  private
    FStates: TList<T>;
    FTransitions: TDictionary<string, T>;
    FCurrentState: T;
    function GetCurrentState: T;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddState(const State: T);
    procedure AddTransition(const CurrentState: T; const Input: string; const NextState: T);
    procedure ProcessInput(const Input: string);
    property CurrentState: T read GetCurrentState;
  end;

implementation

{ TStateMachine<T> }

constructor TStateMachine<T>.Create;
begin
  FStates := TList<T>.Create;
  FTransitions := TDictionary<string, T>.Create;
  FCurrentState := Default(T);
end;

destructor TStateMachine<T>.Destroy;
begin
  FStates.Free;
  FTransitions.Free;
  inherited;
end;

procedure TStateMachine<T>.AddState(const State: T);
begin
  if not FStates.Contains(State) then
    FStates.Add(State);
end;

procedure TStateMachine<T>.AddTransition(const CurrentState: T; const Input: string; const NextState: T);
begin
  FTransitions.AddOrSetValue(GetEnumName(TypeInfo(T), Ord(CurrentState)) + '|' + Input, NextState);
end;

procedure TStateMachine<T>.ProcessInput(const Input: string);
var
  Tokens: TList<string>;
  Token: string;
  Key: string;
begin
  Tokens := TList<string>.Create;
  try
    Tokens.AddRange(Input.Split([' ']));
    for Token in Tokens do
    begin
      Key := GetEnumName(TypeInfo(T), Ord(FCurrentState)) + '|' + Token;
      if FTransitions.TryGetValue(Key, FCurrentState) then
        FCurrentState := FTransitions[Key];
    end;
  finally
    Tokens.Free;
  end;
end;

function TStateMachine<T>.GetCurrentState: T;
begin
  Result := FCurrentState;
end;

end.
