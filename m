Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963135;
	b=DG59SyDj/vkAojBfLcxmgGBDgy2U5uPYH+J023IRGNpOT4jhV57t/1mhVSRoC66yGQap
	 v8OfsIpQ5jDNamCHoQ6pyMqX/fzTo/8+IapIq9X1i+GxGTumKFclyO+XE9OGfq/h8MNvv
	 Fojgj1kz+k47lfKBi4L5UtE2gKmmk+l3hgUycaOIC+zCxELYWIwTSUsMMfrZLN1u2J1tv
	 oMO0bfnRKTYMfXv+Xw8DAtsfWftAwiafYHe6RGYHyScLpQIbmcBJBmAXQI5d1YLThqwCX
	 zKlmMd/t1xUjRDMgLOS5+j9Cplv1uVoSyfwQRCUXtOC4EWBlrbHL+gTzUacPxxOwF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z4CyNUJVtuO33uDiydXKC4Nn79mx1H8amB98bwNd2Z4=;
	b=u+K97RS2zUZoWW80tEfnQAl+hQOWkno4BtD2l+Y9IYOs+lwBcquYPsL2gj15GJMKsyEp
	 BkkuauUt6Kk1MT3cuSofzJSbbu5s+eXCVpHqzMh3erBxXbKmEYOvHU7edVsfLCPnDRC+F
	 TErqp4FlOXKrHBRcIHLsgq6yUai/QxUQGISjCgkkdMitg0jUDfLFSm8ABHc0SiSuo6wjS
	 fSRDAtUNeXqneXlrxznxNiLhEL6v484UJzBMlKYPaxQjMicaaWPsJwXQsqiRQ1mbEl3hX
	 Rk01hEmzNbsJBm7IpFlFZqaPZb+JPU2fVA1o5w9Ppo+aMnvQ0rYFhWKoXWGN8L1oUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FF847rll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8620606A31A;
	Fri, 11 Dec 2026 04:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FF847rll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DB31F0092B;
	Fri, 11 Dec 2026 04:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963135;
	bh=z4CyNUJVtuO33uDiydXKC4Nn79mx1H8amB98bwNd2Z4=;
	h=From:To:Cc:Subject:Date;
	b=FF847rlliKFeIHg058k4EZb7uCtfsrCtVnpjyhV6AEFe6601KF8roIyTdY7a8EpNr
	 HSqs/6gixcR4ljvOrsBZ1KtHSK5K7fhRXj/a2ViK60bsNKHk6espL4UOU3jwjR7waS
	 Ud04vY9IrbHGvUe6qx2tifaeo8TqWrz5tvbqaQ3soCbrDyTlWOF2hZSFdNPFLgzxri
	 gsmCeanBilChuAxtg03K1OlNJJO/08dqTJrJNKtqUBNzfjJB2XG3f4+6k9kmO4WH9U
	 Bb37cXY3Z3Idb1JnOxKlErp2ooU9LxwFug3OUKI52tFLmQemizRsLsttufkpqX1Oq/
	 ppt+oGAgWw11A==
From: Sasha Levin <sashal@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	workflows@vger.kernel.org,
	ksummit@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Kees Cook <kees@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Dan Carpenter <error27@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Julia Lawall <julia.lawall@inria.fr>,
	SJ Park <sj@kernel.org>,
	Bradley Morgan <brads@mainlining.org>
Subject: [GIT PULL] Agent skills for v7.5
Date: Thu, 10 Dec 2026 23:25:31 -0500
Message-ID: <20261211042531.621264-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull the agent skills for 7.5. This is v5 of the series, which Ted
rebased and added a KUnit skill to, with the review comments on it folded
in:

  https://lore.kernel.org/all/20261111225940.1573565-1-tytso@mit.edu/

v5 went into linux-next on next-20261127, and the review fixes were folded
in on December 7. There are no conflicts with your tree as of 7.4-rc6 or
in linux-next.

One objection is still open. Krzysztof doesn't want a new top-level
directory for this and would rather have it under Documentation/ or
tools/. We kept agents/ because the skill format is markdown with its own
layout, which doesn't fit the Documentation/ tooling, and a skill can also
carry scripts. Only coding-assistants.rst, MAINTAINERS and one
cross-reference between skills name the path, so it can move later.

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux.git tags/agents-7.5

for you to fetch changes up to 1c9bea2eee308fe0142c69a61ebad95b067bca4f:

  agents: add a skill to write KUnit tests (2026-12-07 08:09:13 -0500)

----------------------------------------------------------------
Agent skills for v7.5

Add agents/ as a home for skills for coding assistants. Skills use the
Agent Skills format: one directory per skill with a SKILL.md entry point.
Each one points at the process documentation that covers its task and adds
only what assistants tend to get wrong.

 - find-fixes determines the Fixes tag of a bug fix, and returns no tag
   when the origin of the bug cannot be established
 - stable-tag decides whether a fix goes to stable and which releases it
   should reach
 - find-siblings looks for the same bug elsewhere in the tree, with
   Coccinelle when it is available, and reports the sites it finds
 - commit-message writes or reviews commit messages, cover letters and
   pull request text, keeping them short
 - writing-kunit-tests, from Ted Ts'o, designs, writes, verifies and
   reviews KUnit tests

coding-assistants.rst lists the skills, and its bug-fix procedure uses the
first four. Those four only inspect and report: they do not change files,
create commits or tags, or send mail.

----------------------------------------------------------------
Sasha Levin (5):
      agents: add infrastructure for agent resources
      agents: add a skill to determine Fixes tags
      agents: add a skill to determine stable tags
      agents: add a skill to find other instances of a fixed bug
      agents: add a skill to write commit messages

Theodore Ts'o (1):
      agents: add a skill to write KUnit tests

 Documentation/process/coding-assistants.rst        |  37 ++-
 MAINTAINERS                                        |   6 +
 agents/skills/commit-message/SKILL.md              |  48 +++
 agents/skills/find-fixes/SKILL.md                  |  39 +++
 agents/skills/find-siblings/SKILL.md               |  36 +++
 .../skills/find-siblings/references/coccinelle.md  |  66 ++++
 agents/skills/stable-tag/SKILL.md                  |  77 +++++
 agents/skills/writing-kunit-tests/SKILL.md         | 349 +++++++++++++++++++++
 8 files changed, 655 insertions(+), 3 deletions(-)
 create mode 100644 agents/skills/commit-message/SKILL.md
 create mode 100644 agents/skills/find-fixes/SKILL.md
 create mode 100644 agents/skills/find-siblings/SKILL.md
 create mode 100644 agents/skills/find-siblings/references/coccinelle.md
 create mode 100644 agents/skills/stable-tag/SKILL.md
 create mode 100644 agents/skills/writing-kunit-tests/SKILL.md

-- 
Thanks,
Sasha
