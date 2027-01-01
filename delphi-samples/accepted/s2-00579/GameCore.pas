unit GameCore;

interface

type
  TGameResult = reference to function: string;

  IGame = interface
    procedure Play(Result: TGameResult);
  end;

implementation

end.
