package diceover.api.Repositories.Character;

import diceover.api.Entities.Character.CharacterStat;
import diceover.api.Entities.Character.CharacterStatId;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CharacterStatRepository  extends JpaRepository<CharacterStat, CharacterStatId> {
}
