package EMIplanner.com.klu.leps.loan;

import EMIplanner.com.klu.leps.model.Prepayment;
import EMIplanner.com.klu.leps.strategy.RatePolicy;

public class EduLoan extends HomeLoan {
    public EduLoan(double principal, RatePolicy ratePolicy, int months, Prepayment[] prepayments) {
        super(principal, ratePolicy, months, prepayments);
    }
}
