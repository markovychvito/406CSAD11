package ua.lpnu.ki406;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class CalculatorTest {
    @Test
    void BasicAddition() {
        assertEquals(5, new Calculator().add(2, 3));
    }
}
