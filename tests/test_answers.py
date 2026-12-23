"""The published answers must match what the SQL returns."""
from verify import run

R = run()


def test_q1_seventh_highest_imps_debit():
    assert R["q1"][["Txn_id", "Transaction_Amt"]].values.tolist() == [["64B08A24", 9525]]


def test_q2_channel_counts():
    counts = dict(zip(R["q2"]["Category"], R["q2"]["No_of_Txns"]))
    assert counts == {"IMPS": 272, "IFT": 89, "UPI": 86, "NEFT": 33, "RTGS": 21} and sum(counts.values()) == 501


def test_q3_load_amount_summary():
    assert R["q3"].iloc[0].tolist() == [352, 4894.26, 108, 9950, 2914.07]


def test_q4_january_cohort():
    jan = R["q4"].query("cohort_month == 1")
    assert dict(zip(jan["active_month"], jan["active_users"])) == {1: 8, 2: 5, 3: 8, 4: 7, 5: 7, 6: 7, 7: 8}


def test_q5_top_user():
    assert R["q5"].values.tolist() == [[8, -35804]]
