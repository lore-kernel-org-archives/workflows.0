Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806994;
	b=SGEk+OvPQSnjRQ+VDjeRq+qIXau9asaKD/jmQHNc9LNAr35g7LURs9D4klpH5x02zob0
	 e5q3BXx0VY+oZn7V9i5Z/Vev/CPPx5IG80yCykExFJxOFJ+FdyE7d854RRLfPtlXX6Wyx
	 HijBJ+mn24u7VO085nEbrTgFeEVvEvP2SAz7hldqhIda0ECzR1b6sxmXnpn/qRK1TqxTS
	 9fvsE5JSua5vNIHYFoqtIK+CS7Pb6BD9k7664v4qlNrGCJ/LjDaELp3IRqXSZUhV6ZNct
	 t1tFaeLiwJqSjTnUrUD5E8r4KzhZJbP4YNVoUYX5qvOymqPC7MkXqdAipycdXafuXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806994;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IO90FIE4f/KBzLNccPmmc/5YgKQ5sN8aB+y4VbF3dMY=;
	b=cQJ7qvTProfPsDTkhu+Efaui8Y1xFp1DkZkaqeq2GmrccwW+TL9KWy7RK4nUtQ8BnXFG
	 VtCbTDet03e9K973o16f1lT7cm9rAAG6uWRFmEobbcFAkE57AaWSEJf4g1qgS3RKmFiQ9
	 mPhe3ajSk6rHh0oBDyiuYSwqDeyzvNUrz+EZ2BHIfpAFGvYnfLkd7qeOAr+/En7XkD3Nw
	 SD3ouaWYQaWy1pwvM0gPoiaFTmUcGDiDdvosVMkOSYVNeofCImYTIBnzY1lc9U3Yrnie+
	 qdA1TbaD5AQZjrdFBzciKYwqUjRTJyeUKO3VggOLwuTjxaocUlpdE8M7VHaZBUhHINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+kWM5Uv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80626606A31A;
	Sun, 20 Dec 2026 22:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+kWM5Uv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2881F000D9;
	Sun, 20 Dec 2026 22:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806994;
	bh=IO90FIE4f/KBzLNccPmmc/5YgKQ5sN8aB+y4VbF3dMY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d+kWM5UvSXcuZv1YJ9+E+maKjRcwyd3WA1rIVDRJvsGsirioieGECvsAwi79iXPDX
	 MKpIoLJl5MWvMzPdGyyNnkxTCMpMFysNMUACfgEoFfp1uGjHCwPzw/otXKxm73Mqxc
	 X54rr61FdHqfyxo4tHFk5nnE1k0Kdu7i29GqbXJZtOK4CGhXiFDb66aPU5TSqZqwoD
	 fLOwMKQ9HBx2zb9MMD2L32dIXLmVQwQMvIV6tgKnYBv9/x+1EWvRr8lEx2Dl1BU4L+
	 Ah+T7m58i4apOjP4iw49aDE1DV1TO4ItIWJK7T8zCUcQ5a3ktDyUTgSCHuOuMq+US4
	 uHkrG2+GUTDHw==
Date: Sun, 20 Dec 2026 14:49:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Theodore Ts'o
 <tytso@mit.edu>, Lorenzo Stoakes <ljs@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Vlastimil Babka <vbabka@kernel.org>,
 workflows@vger.kernel.org, ksummit@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mark Brown <broonie@kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton
 <akpm@linux-foundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Mauro Carvalho Chehab
 <mchehab+huawei@kernel.org>, Leon Romanovsky <leon@kernel.org>, Konstantin
 Ryabitsev <konstantin@linuxfoundation.org>, Thorsten Leemhuis
 <linux@leemhuis.info>, "Michael S. Tsirkin" <mst@redhat.com>, Kees Cook
 <kees@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>, Dan Carpenter
 <error27@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Alexei Starovoitov
 <alexei.starovoitov@gmail.com>, Julia Lawall <julia.lawall@inria.fr>, SJ
 Park <sj@kernel.org>, Bradley Morgan <brads@mainlining.org>
Subject: Re: [GIT PULL] Agent skills for v7.5
Message-ID: <20261220144952.7355ed03@kernel.org>
In-Reply-To: <20261211042531.621264-1-sashal@kernel.org>
References: <20261211042531.621264-1-sashal@kernel.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 23:25:31 -0500 Sasha Levin wrote:
> Add agents/ as a home for skills for coding assistants. Skills use the
> Agent Skills format: one directory per skill with a SKILL.md entry point.
> Each one points at the process documentation that covers its task and adds
> only what assistants tend to get wrong.
> 
>  - find-fixes determines the Fixes tag of a bug fix, and returns no tag
>    when the origin of the bug cannot be established
>  - stable-tag decides whether a fix goes to stable and which releases it
>    should reach
>  - find-siblings looks for the same bug elsewhere in the tree, with
>    Coccinelle when it is available, and reports the sites it finds
>  - commit-message writes or reviews commit messages, cover letters and
>    pull request text, keeping them short
>  - writing-kunit-tests, from Ted Ts'o, designs, writes, verifies and
>    reviews KUnit tests
> 
> coding-assistants.rst lists the skills, and its bug-fix procedure uses the
> first four. Those four only inspect and report: they do not change files,
> create commits or tags, or send mail.

Is there any guidance on what should end up in the "skill" files
and what is the sensitivity to different models here?
The first two things you're adding (fixes and stable) most models
get right (or should I say on a quick read on what you're adding 
I don't think it will make much difference in cases they get wrong).

For code review (sashiko, review prompts) we seem to periodically
revisit the topic of models getting better and the written down
instructions becoming noise / waste of input tokens.

Is it reasonable to have some benchmarks to check which content
matters and whether it still matters as training ingests
all our rants?
