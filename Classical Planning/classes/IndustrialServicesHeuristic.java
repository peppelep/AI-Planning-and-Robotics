package planner;

import fr.uga.pddl4j.heuristics.state.RelaxedGraphHeuristic;
import fr.uga.pddl4j.planners.statespace.search.Node;
import fr.uga.pddl4j.problem.Problem;
import fr.uga.pddl4j.problem.State;
import fr.uga.pddl4j.problem.operator.Condition;
import fr.uga.pddl4j.problem.operator.Action;

public final class IndustrialServicesHeuristic extends RelaxedGraphHeuristic {

    public IndustrialServicesHeuristic(Problem problem) {
        super(problem);
        super.setAdmissible(false);
    }

    @Override
    public int estimate(final State state, final Condition goal) {
        super.setGoal(goal);
        super.expandRelaxedPlanningGraph(state);
        return super.isGoalReachable() ? 0 : Integer.MAX_VALUE;
    }

    @Override
    public double estimate(final Node node, final Condition goal) {
        return estimate((State) node, goal);
    }

    public double estimate(State state, Condition goal, Action a, double previousHeuristic) {
        super.setGoal(goal);
        this.expandRelaxedPlanningGraph(state);

        double currentHeuristic = previousHeuristic;
        if (a.getName().equals("scarica")) {
            a.
            currentHeuristic -= 1;
        } else if (a.getName().equals("carica_contenuto")) {
            currentHeuristic -= 0.7;
        } else if (a.getName().equals("carica_box")) {
            currentHeuristic -= 0.5;
        } else if (a.getName().equals("spostamento")) {
            currentHeuristic += 0.3;
        }

        return super.isGoalReachable() ? currentHeuristic : Integer.MAX_VALUE;
    }
}

