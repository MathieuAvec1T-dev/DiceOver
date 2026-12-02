package diceover.api.Repositories.Character;

import diceover.api.Entities.Character.Character;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CharacterRepository extends JpaRepository<Character, Integer> {
}
