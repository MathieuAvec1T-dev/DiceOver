package diceover.api.Services.User;

import diceover.api.Entities.User.Token;
import diceover.api.Entities.User.User;
import diceover.api.Repositories.User.TokenRepository;
import diceover.api.Repositories.User.UserRepository;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.JwsHeader;
import org.springframework.security.oauth2.jwt.JwtClaimsSet;
import org.springframework.security.oauth2.jwt.JwtEncoder;
import org.springframework.security.oauth2.jwt.JwtEncoderParameters;
import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.HexFormat;

@Service
public class TokenService {
    private final JwtEncoder jwtEncoder;
    private final TokenRepository tokenRepository;
    private final UserRepository userRepository;

    public TokenService(JwtEncoder jwtEncoder, TokenRepository tokenRepository, UserRepository userRepository) {
        this.jwtEncoder = jwtEncoder;
        this.tokenRepository = tokenRepository;
        this.userRepository = userRepository;
    }

    /**
     * Get a {@link User} by its {@link Token}.
     * @param tokenValue {@link Token} value sent by {@link User}.
     * @return the {@link User} corresponding to the {@link Token}.
     */
    public User findUserByToken(String tokenValue){
        return tokenRepository.findByValue(hashSHA256(tokenValue)).orElseThrow(()-> new BadCredentialsException("Invalid token.")).getUser();
    }

    /**
     * Create a {@link Token} for a {@link User}.
     * @param user {@link User} needing the creation.
     * @return the updated {@link Token}.
     */
    public Token createToken(User user){
        if(tokenRepository.findByUser(user).isPresent()) return updateToken(user);
        String jwtValue = newTokenValue(user);
        Token token = new Token();
        token.setUser(user);
        token.setValue(hashSHA256(jwtValue));
        user.setToken(token);
        userRepository.save(user);
        Token tokenToSend = new Token();
        tokenToSend.setUser(user);
        tokenToSend.setValue(jwtValue);
        return tokenToSend;
    }

    /**
     * Update the {@link Token} of a {@link User}.
     * @param user {@link User} needing the update.
     * @return the Updated {@link Token}.
     */
    public Token updateToken(User user) {
        if(tokenRepository.findByUser(user).isEmpty()) return createToken(user);
        String jwtValue = newTokenValue(user);
        tokenRepository.delete(tokenRepository.findByUser(user).get());
        Token token = new Token();
        token.setValue(hashSHA256(jwtValue));
        token.setUser(user);
        user.setToken(token);
        userRepository.save(user);
        Token tokenToSend = new Token();
        tokenToSend.setUser(user);
        tokenToSend.setValue(jwtValue);
        return tokenToSend;
    }

    /**
     * Creates a new {@link Token} value.
     * @param user {@link User} needing a new token.
     * @return the {@link Token} value.
     */
    private String newTokenValue(User user) {
        Instant now = Instant.now();
        JwtClaimsSet claimsSet = JwtClaimsSet.builder().issuer("DiceHall").subject(String.valueOf(user.getId())).issuedAt(now).expiresAt(now.plus(365, ChronoUnit.DAYS)).build();
        return jwtEncoder.encode(JwtEncoderParameters.from(JwsHeader.with(MacAlgorithm.HS256).build(), claimsSet)).getTokenValue();
    }

    private String hashSHA256(String stringToHash) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(stringToHash.getBytes(StandardCharsets.UTF_8))); // lowercase hex
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("OWNERRORError with code: T1");
        }
    }

    private boolean matchesSHA256(String stringToTest, String hashed) {
        return hashSHA256(stringToTest).equalsIgnoreCase(hashed);
    }
}
