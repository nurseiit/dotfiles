import { execFileSync } from "node:child_process";
import { homedir } from "node:os";

const STYLE = {
	color: "\x1b[38;5;245m",
	reset: "\x1b[39m",
	branchIcon: "\uf126 ",
	pathSeparator: "\ue0b1 ",
} as const;

const GIT_COMMANDS = [
	["symbolic-ref", "--short", "-q", "HEAD"],
	["rev-parse", "--short", "HEAD"],
] as const;

const LIFECYCLE_EVENTS = [
	"session_start",
	"session_switch",
	"before_agent_start",
] as const;

type Location = { icon: string; text: string };

type Context = {
	cwd: string;
	ui?: { setStatus?: (key: string, text: string) => void };
};

type ExtensionHost = {
	on(
		event: (typeof LIFECYCLE_EVENTS)[number],
		handler: (event: unknown, ctx: Context) => void,
	): void;
};

const gitText = (cwd: string, args: readonly string[]) => {
	try {
		return execFileSync("git", args, {
			cwd,
			encoding: "utf8",
			stdio: ["ignore", "pipe", "ignore"],
		}).trim();
	} catch {
		return undefined;
	}
};

const homePath = (cwd: string) => {
	const home = homedir();
	if (cwd === home) {
		return "~";
	}
	return cwd.startsWith(`${home}/`) ? `~/${cwd.slice(home.length + 1)}` : cwd;
};

const resolveLocation = (cwd: string): Location => {
	const branch = GIT_COMMANDS.map((args) => gitText(cwd, args)).find(Boolean);
	return branch
		? { icon: STYLE.branchIcon, text: branch }
		: { icon: STYLE.pathSeparator, text: homePath(cwd) };
};

const paint = ({ icon, text }: Location) =>
	`${STYLE.color}${icon}${text}${STYLE.reset}`;

export default function statusLocation(pi: ExtensionHost) {
	const update = (_event: unknown, ctx: Context) => {
		if (!ctx.ui?.setStatus) {
			return;
		}
		ctx.ui.setStatus("location", paint(resolveLocation(ctx.cwd)));
	};

	for (const event of LIFECYCLE_EVENTS) {
		pi.on(event, update);
	}
}
